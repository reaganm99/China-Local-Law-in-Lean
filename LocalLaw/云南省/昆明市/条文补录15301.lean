import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第二十条（节选）　公安、交通安全管理等部门应当在中小学、幼儿园门前的道路施划人行横道线，设置强制减速带和提示标志，确保师生安全通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2bcc2f292a39_20 : Rule :=
  ⟨"公安、交通安全管理等部门", "公安、交通安全管理等部门", "", "在中小学、幼儿园门前的道路施划人行横道线，设置强制减速带和提示标志，确保师生安全通行", .duty⟩
theorem rule_2bcc2f292a39_20 (e : Evidence) :
    review check_2bcc2f292a39_20 e = outcome check_2bcc2f292a39_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bcc2f292a39_20.context = .yes ∧ e.party check_2bcc2f292a39_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bcc2f292a39_20.action = .yes ∧ qualification check_2bcc2f292a39_20 e = .yes :=
  review_iff check_2bcc2f292a39_20 e
example : tests check_2bcc2f292a39_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立由教育、体育、卫生、财政、公安、食品和药品监督、人力资源和社会保障等部门以及工会、共青团、妇联参加的学生体质健康促进工作联席会议制度，每年定期召开会议，协调学生体质健康促进工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72f7661f52a4_29 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "建立由教育、体育、卫生、财政、公安、食品和药品监督、人力资源和社会保障等部门以及工会、共青团、妇联参加的学生体质健康促进工作联席会议制度，每年定期召开会议，协调学生体质健康促进工作", .duty⟩
theorem rule_72f7661f52a4_29 (e : Evidence) :
    review check_72f7661f52a4_29 e = outcome check_72f7661f52a4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_72f7661f52a4_29.context = .yes ∧ e.party check_72f7661f52a4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72f7661f52a4_29.action = .yes ∧ qualification check_72f7661f52a4_29 e = .yes :=
  review_iff check_72f7661f52a4_29 e
example : tests check_72f7661f52a4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第三条（节选）　代表议案应当在市人民代表大会主席团（以下简称主席团）决定的议案截止时间前提出。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6e0292b4402_3 : Rule :=
  ⟨"代表议案", "代表议案", "", "在市人民代表大会主席团（以下简称主席团）决定的议案截止时间前提出", .duty⟩
theorem rule_d6e0292b4402_3 (e : Evidence) :
    review check_d6e0292b4402_3 e = outcome check_d6e0292b4402_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6e0292b4402_3.context = .yes ∧ e.party check_d6e0292b4402_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6e0292b4402_3.action = .yes ∧ qualification check_d6e0292b4402_3 e = .yes :=
  review_iff check_d6e0292b4402_3 e
example : tests check_d6e0292b4402_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad2f08168a05_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施", .choice⟩
theorem rule_ad2f08168a05_49 (e : Evidence) :
    review check_ad2f08168a05_49 e = outcome check_ad2f08168a05_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad2f08168a05_49.context = .yes ∧ e.party check_ad2f08168a05_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad2f08168a05_49.action = .yes ∧ qualification check_ad2f08168a05_49 e = .yes :=
  review_iff check_ad2f08168a05_49 e
example : tests check_ad2f08168a05_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第二十七条（节选）　调整公共汽车客运线路应当征求公安机关交通管理部门和公众的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d63762267307_27 : Rule :=
  ⟨"调整公共汽车客运线路", "本分句依上下文确定的适用主体", "", "征求公安机关交通管理部门和公众的意见", .duty⟩
theorem rule_d63762267307_27 (e : Evidence) :
    review check_d63762267307_27 e = outcome check_d63762267307_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d63762267307_27.context = .yes ∧ e.party check_d63762267307_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d63762267307_27.action = .yes ∧ qualification check_d63762267307_27 e = .yes :=
  review_iff check_d63762267307_27 e
example : tests check_d63762267307_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第十一条（节选）　公园的绿化养护、卫生保洁、安全保卫等事项可以采取社会化方式运作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e033b96895f6_11 : Rule :=
  ⟨"公园的绿化养护、卫生保洁、安全保卫等事项", "公园的绿化养护、卫生保洁、安全保卫等事项", "", "采取社会化方式运作", .choice⟩
theorem rule_e033b96895f6_11 (e : Evidence) :
    review check_e033b96895f6_11 e = outcome check_e033b96895f6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e033b96895f6_11.context = .yes ∧ e.party check_e033b96895f6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e033b96895f6_11.action = .yes ∧ qualification check_e033b96895f6_11 e = .yes :=
  review_iff check_e033b96895f6_11 e
example : tests check_e033b96895f6_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第十五条（节选）　游客应当爱护公物、爱护环境、文明游园；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e033b96895f6_15 : Rule :=
  ⟨"游客", "本分句依上下文确定的适用主体", "", "爱护公物、爱护环境、文明游园", .duty⟩
theorem rule_e033b96895f6_15 (e : Evidence) :
    review check_e033b96895f6_15 e = outcome check_e033b96895f6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e033b96895f6_15.context = .yes ∧ e.party check_e033b96895f6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e033b96895f6_15.action = .yes ∧ qualification check_e033b96895f6_15 e = .yes :=
  review_iff check_e033b96895f6_15 e
example : tests check_e033b96895f6_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第十七条（节选）　《养犬登记证》有效期为一年，养犬人应当于有效期届满前30日内，持《养犬登记证》到居住地公安派出所办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_989a2c6474d8_17 : Rule :=
  ⟨"《养犬登记证》有效期为一年，养犬人", "本分句依上下文确定的适用主体", "", "于有效期届满前30日内，持《养犬登记证》到居住地公安派出所办理相关手续", .duty⟩
theorem rule_989a2c6474d8_17 (e : Evidence) :
    review check_989a2c6474d8_17 e = outcome check_989a2c6474d8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_989a2c6474d8_17.context = .yes ∧ e.party check_989a2c6474d8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_989a2c6474d8_17.action = .yes ∧ qualification check_989a2c6474d8_17 e = .yes :=
  review_iff check_989a2c6474d8_17 e
example : tests check_989a2c6474d8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第三十三条（节选）　地下管线信息的存储、处理、传递、使用、销毁应当按照国家有关保密规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ada2b8e38d2_33 : Rule :=
  ⟨"地下管线信息的存储、处理、传递、使用、销毁", "本分句依上下文确定的适用主体", "", "按照国家有关保密规定执行", .duty⟩
theorem rule_7ada2b8e38d2_33 (e : Evidence) :
    review check_7ada2b8e38d2_33 e = outcome check_7ada2b8e38d2_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ada2b8e38d2_33.context = .yes ∧ e.party check_7ada2b8e38d2_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ada2b8e38d2_33.action = .yes ∧ qualification check_7ada2b8e38d2_33 e = .yes :=
  review_iff check_7ada2b8e38d2_33 e
example : tests check_7ada2b8e38d2_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第十九条（节选）　超计划用水累进加价水费交同级财政专户储存，专项用于节水技术示范推广、宣传、奖励，补助城市供节水设施建设，行业管理和城市水资源保护等，不得挪作他用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07a174633bef_19 : Rule :=
  ⟨"超计划用水累进加价水费交同级财政专户储存，专项用于节水技术示范推广、宣传、奖励，补助城市供节水设施建设，行业管理和城市水资源保护等，", "本分句依上下文确定的适用主体", "", "挪作他用", .ban⟩
theorem rule_07a174633bef_19 (e : Evidence) :
    review check_07a174633bef_19 e = outcome check_07a174633bef_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_07a174633bef_19.context = .yes ∧ e.party check_07a174633bef_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07a174633bef_19.action = .yes ∧ qualification check_07a174633bef_19 e = .yes :=
  review_iff check_07a174633bef_19 e
example : tests check_07a174633bef_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第五条（节选）　规划、住建、公安、环保、交通、水务、工商、园林绿化、消防等行政管理部门及城市供水、供电、排水、通讯、燃气等单位，应当按照各自职责配合城市道路行政主管部门做好城市道路管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_683f3652a228_5 : Rule :=
  ⟨"规划、住建、公安、环保、交通、水务、工商、园林绿化、消防等行政管理部门及城市供水、供电、排水、通讯、燃气等单位，", "本分句依上下文确定的适用主体", "", "按照各自职责配合城市道路行政主管部门做好城市道路管理工作", .duty⟩
theorem rule_683f3652a228_5 (e : Evidence) :
    review check_683f3652a228_5 e = outcome check_683f3652a228_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_683f3652a228_5.context = .yes ∧ e.party check_683f3652a228_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_683f3652a228_5.action = .yes ∧ qualification check_683f3652a228_5 e = .yes :=
  review_iff check_683f3652a228_5 e
example : tests check_683f3652a228_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第十八条（节选）　行道树栽植应当符合行人和车辆通行安全的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9068056a7dfd_18 : Rule :=
  ⟨"行道树栽植", "本分句依上下文确定的适用主体", "", "符合行人和车辆通行安全的要求", .duty⟩
theorem rule_9068056a7dfd_18 (e : Evidence) :
    review check_9068056a7dfd_18 e = outcome check_9068056a7dfd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9068056a7dfd_18.context = .yes ∧ e.party check_9068056a7dfd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9068056a7dfd_18.action = .yes ∧ qualification check_9068056a7dfd_18 e = .yes :=
  review_iff check_9068056a7dfd_18 e
example : tests check_9068056a7dfd_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第三十七条（节选）　市、县（市、区）绿化行政管理部门应当做好城镇绿化植物的病、虫害预测预防工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9068056a7dfd_37 : Rule :=
  ⟨"市、县（市、区）绿化行政管理部门", "市、县（市、区）绿化行政管理部门", "", "做好城镇绿化植物的病、虫害预测预防工作", .duty⟩
theorem rule_9068056a7dfd_37 (e : Evidence) :
    review check_9068056a7dfd_37 e = outcome check_9068056a7dfd_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9068056a7dfd_37.context = .yes ∧ e.party check_9068056a7dfd_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9068056a7dfd_37.action = .yes ∧ qualification check_9068056a7dfd_37 e = .yes :=
  review_iff check_9068056a7dfd_37 e
example : tests check_9068056a7dfd_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三条（节选）　大气污染防治应当坚持保护优先、规划先行；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2de1d706e95b_3 : Rule :=
  ⟨"大气污染防治", "本分句依上下文确定的适用主体", "", "坚持保护优先、规划先行", .duty⟩
theorem rule_2de1d706e95b_3 (e : Evidence) :
    review check_2de1d706e95b_3 e = outcome check_2de1d706e95b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2de1d706e95b_3.context = .yes ∧ e.party check_2de1d706e95b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2de1d706e95b_3.action = .yes ∧ qualification check_2de1d706e95b_3 e = .yes :=
  review_iff check_2de1d706e95b_3 e
example : tests check_2de1d706e95b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十四条（节选）　教育、公安等相关部门接到安全事故报告后应当根据事故类型启动相应的应急预案，开展事故原因调查，适时通报事故调查和处置情况，恢复正常的教育教学秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe97ab6ebb28_14 : Rule :=
  ⟨"教育、公安等相关部门接到安全事故报告后", "本分句依上下文确定的适用主体", "", "根据事故类型启动相应的应急预案，开展事故原因调查，适时通报事故调查和处置情况，恢复正常的教育教学秩序", .duty⟩
theorem rule_fe97ab6ebb28_14 (e : Evidence) :
    review check_fe97ab6ebb28_14 e = outcome check_fe97ab6ebb28_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe97ab6ebb28_14.context = .yes ∧ e.party check_fe97ab6ebb28_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe97ab6ebb28_14.action = .yes ∧ qualification check_fe97ab6ebb28_14 e = .yes :=
  review_iff check_fe97ab6ebb28_14 e
example : tests check_fe97ab6ebb28_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十六条（节选）　学校发生安全事故，学生及其监护人应当配合相关部门依法进行安全事故调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe97ab6ebb28_16 : Rule :=
  ⟨"学校发生安全事故，学生及其监护人", "本分句依上下文确定的适用主体", "", "配合相关部门依法进行安全事故调查处理", .duty⟩
theorem rule_fe97ab6ebb28_16 (e : Evidence) :
    review check_fe97ab6ebb28_16 e = outcome check_fe97ab6ebb28_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe97ab6ebb28_16.context = .yes ∧ e.party check_fe97ab6ebb28_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe97ab6ebb28_16.action = .yes ∧ qualification check_fe97ab6ebb28_16 e = .yes :=
  review_iff check_fe97ab6ebb28_16 e
example : tests check_fe97ab6ebb28_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第十九条（节选）　事故调查组可以聘请具有相应资质或者能力的中介服务机构、专家、专业人员参与事故调查工作，听取对专业技术问题的意见。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_805215e0c397_19 : Rule :=
  ⟨"事故调查组", "本分句依上下文确定的适用主体", "", "聘请具有相应资质或者能力的中介服务机构、专家、专业人员参与事故调查工作，听取对专业技术问题的意见", .choice⟩
theorem rule_805215e0c397_19 (e : Evidence) :
    review check_805215e0c397_19 e = outcome check_805215e0c397_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_805215e0c397_19.context = .yes ∧ e.party check_805215e0c397_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_805215e0c397_19.action = .yes ∧ qualification check_805215e0c397_19 e = .yes :=
  review_iff check_805215e0c397_19 e
example : tests check_805215e0c397_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第七条（节选）　政府及其劳动保障、人事、公安、工商、民政、司法、卫生、质量技术监督、安全生产监督管理等有关行政管理部门，应当在各自职权范围内支持工会做好劳动法律监督工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34dc228e38ec_7 : Rule :=
  ⟨"政府及其劳动保障、人事、公安、工商、民政、司法、卫生、质量技术监督、安全生产监督管理等有关行政管理部门，", "本分句依上下文确定的适用主体", "", "在各自职权范围内支持工会做好劳动法律监督工作", .duty⟩
theorem rule_34dc228e38ec_7 (e : Evidence) :
    review check_34dc228e38ec_7 e = outcome check_34dc228e38ec_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_34dc228e38ec_7.context = .yes ∧ e.party check_34dc228e38ec_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34dc228e38ec_7.action = .yes ∧ qualification check_34dc228e38ec_7 e = .yes :=
  review_iff check_34dc228e38ec_7 e
example : tests check_34dc228e38ec_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第二十二条（节选）　本市应当扶持发展健康产业、健康事业，倡导身心、社会、生态健康理念，培养全民健康生活方式，建设中国健康之城。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fde551179e24_22 : Rule :=
  ⟨"本市", "本分句依上下文确定的适用主体", "", "扶持发展健康产业、健康事业，倡导身心、社会、生态健康理念，培养全民健康生活方式，建设中国健康之城", .duty⟩
theorem rule_fde551179e24_22 (e : Evidence) :
    review check_fde551179e24_22 e = outcome check_fde551179e24_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_fde551179e24_22.context = .yes ∧ e.party check_fde551179e24_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fde551179e24_22.action = .yes ∧ qualification check_fde551179e24_22 e = .yes :=
  review_iff check_fde551179e24_22 e
example : tests check_fde551179e24_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第五条（节选）　户外广告设施的设置，应当根据城乡的风貌、格局和区域功能、道路特点等，统一规划、整体设计、分区控制、合理布局、确保安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ba129a496f0_5 : Rule :=
  ⟨"户外广告设施的设置，", "本分句依上下文确定的适用主体", "", "根据城乡的风貌、格局和区域功能、道路特点等，统一规划、整体设计、分区控制、合理布局、确保安全", .duty⟩
theorem rule_9ba129a496f0_5 (e : Evidence) :
    review check_9ba129a496f0_5 e = outcome check_9ba129a496f0_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ba129a496f0_5.context = .yes ∧ e.party check_9ba129a496f0_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ba129a496f0_5.action = .yes ∧ qualification check_9ba129a496f0_5 e = .yes :=
  review_iff check_9ba129a496f0_5 e
example : tests check_9ba129a496f0_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十六条（节选）　设置户外广告设施的，应当向所在地县级以上城市管理行政部门申请，取得《昆明市户外广告设施设置许可证》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ba129a496f0_16 : Rule :=
  ⟨"设置户外广告设施的，", "本分句依上下文确定的适用主体", "", "向所在地县级以上城市管理行政部门申请，取得《昆明市户外广告设施设置许可证》", .duty⟩
theorem rule_9ba129a496f0_16 (e : Evidence) :
    review check_9ba129a496f0_16 e = outcome check_9ba129a496f0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ba129a496f0_16.context = .yes ∧ e.party check_9ba129a496f0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ba129a496f0_16.action = .yes ∧ qualification check_9ba129a496f0_16 e = .yes :=
  review_iff check_9ba129a496f0_16 e
example : tests check_9ba129a496f0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十三条（节选）　机场、车站、码头、医疗机构、大型商场、娱乐场所等公共场所，应当逐步配备独立的母婴室和设置方便残疾人、儿童及行动不便者使用的厕位或者亲子共用厕位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7299504fe63b_23 : Rule :=
  ⟨"机场、车站、码头、医疗机构、大型商场、娱乐场所等公共场所，", "本分句依上下文确定的适用主体", "", "逐步配备独立的母婴室和设置方便残疾人、儿童及行动不便者使用的厕位或者亲子共用厕位", .duty⟩
theorem rule_7299504fe63b_23 (e : Evidence) :
    review check_7299504fe63b_23 e = outcome check_7299504fe63b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7299504fe63b_23.context = .yes ∧ e.party check_7299504fe63b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7299504fe63b_23.action = .yes ∧ qualification check_7299504fe63b_23 e = .yes :=
  review_iff check_7299504fe63b_23 e
example : tests check_7299504fe63b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十一条（节选）　施工中应当确保文物保护单位的安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1205c19a06f3_11 : Rule :=
  ⟨"施工中", "本分句依上下文确定的适用主体", "", "确保文物保护单位的安全", .duty⟩
theorem rule_1205c19a06f3_11 (e : Evidence) :
    review check_1205c19a06f3_11 e = outcome check_1205c19a06f3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1205c19a06f3_11.context = .yes ∧ e.party check_1205c19a06f3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1205c19a06f3_11.action = .yes ∧ qualification check_1205c19a06f3_11 e = .yes :=
  review_iff check_1205c19a06f3_11 e
example : tests check_1205c19a06f3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二十四条（节选）　所有人或者使用人发生改变的，应当与文物行政主管部门重新签订文物保护责任书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1205c19a06f3_24 : Rule :=
  ⟨"所有人或者使用人发生改变的，", "本分句依上下文确定的适用主体", "", "与文物行政主管部门重新签订文物保护责任书", .duty⟩
theorem rule_1205c19a06f3_24 (e : Evidence) :
    review check_1205c19a06f3_24 e = outcome check_1205c19a06f3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1205c19a06f3_24.context = .yes ∧ e.party check_1205c19a06f3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1205c19a06f3_24.action = .yes ∧ qualification check_1205c19a06f3_24 e = .yes :=
  review_iff check_1205c19a06f3_24 e
example : tests check_1205c19a06f3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第十条（节选）　火化遗体应当提供公安机关或者卫生行政管理部门规定的医疗机构出具的死亡证明；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_966939bbf22f_10 : Rule :=
  ⟨"火化遗体", "本分句依上下文确定的适用主体", "", "提供公安机关或者卫生行政管理部门规定的医疗机构出具的死亡证明", .duty⟩
theorem rule_966939bbf22f_10 (e : Evidence) :
    review check_966939bbf22f_10 e = outcome check_966939bbf22f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_966939bbf22f_10.context = .yes ∧ e.party check_966939bbf22f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_966939bbf22f_10.action = .yes ∧ qualification check_966939bbf22f_10 e = .yes :=
  review_iff check_966939bbf22f_10 e
example : tests check_966939bbf22f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第十八条（节选）　殡仪馆应当提供遗体运送、冷藏、火化保障性服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_966939bbf22f_18 : Rule :=
  ⟨"殡仪馆", "本分句依上下文确定的适用主体", "", "提供遗体运送、冷藏、火化保障性服务", .duty⟩
theorem rule_966939bbf22f_18 (e : Evidence) :
    review check_966939bbf22f_18 e = outcome check_966939bbf22f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_966939bbf22f_18.context = .yes ∧ e.party check_966939bbf22f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_966939bbf22f_18.action = .yes ∧ qualification check_966939bbf22f_18 e = .yes :=
  review_iff check_966939bbf22f_18 e
example : tests check_966939bbf22f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第十七条（节选）　公安机关或者流动人口服务管理中心（站）应当向流动人口提供本人的居住登记信息或者居住证信息的查询服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ea0235e0099_17 : Rule :=
  ⟨"公安机关或者流动人口服务管理中心（站）", "本分句依上下文确定的适用主体", "", "向流动人口提供本人的居住登记信息或者居住证信息的查询服务", .duty⟩
theorem rule_3ea0235e0099_17 (e : Evidence) :
    review check_3ea0235e0099_17 e = outcome check_3ea0235e0099_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ea0235e0099_17.context = .yes ∧ e.party check_3ea0235e0099_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ea0235e0099_17.action = .yes ∧ qualification check_3ea0235e0099_17 e = .yes :=
  review_iff check_3ea0235e0099_17 e
example : tests check_3ea0235e0099_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第十八条（节选）　公安机关以及流动人口服务管理中心（站）应当对流动人口的居住情况进行核实；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ea0235e0099_18 : Rule :=
  ⟨"公安机关以及流动人口服务管理中心（站）", "本分句依上下文确定的适用主体", "", "对流动人口的居住情况进行核实", .duty⟩
theorem rule_3ea0235e0099_18 (e : Evidence) :
    review check_3ea0235e0099_18 e = outcome check_3ea0235e0099_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ea0235e0099_18.context = .yes ∧ e.party check_3ea0235e0099_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ea0235e0099_18.action = .yes ∧ qualification check_3ea0235e0099_18 e = .yes :=
  review_iff check_3ea0235e0099_18 e
example : tests check_3ea0235e0099_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第二十条（节选）　公安机关依法查验《云南省居住证》时，被查验的单位和个人应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ea0235e0099_20 : Rule :=
  ⟨"公安机关依法查验《云南省居住证》时", "被查验的单位和个人", "", "予以配合", .duty⟩
theorem rule_3ea0235e0099_20 (e : Evidence) :
    review check_3ea0235e0099_20 e = outcome check_3ea0235e0099_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ea0235e0099_20.context = .yes ∧ e.party check_3ea0235e0099_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ea0235e0099_20.action = .yes ∧ qualification check_3ea0235e0099_20 e = .yes :=
  review_iff check_3ea0235e0099_20 e
example : tests check_3ea0235e0099_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第二十一条（节选）　物业服务单位对占用、堵塞、封闭公共疏散通道、安全出口、消防车通道及影响消防车登高作业的行为，应当予以劝阻、制止；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30b2145e9465_21 : Rule :=
  ⟨"物业服务单位对占用、堵塞、封闭公共疏散通道、安全出口、消防车通道及影响消防车登高作业的行为，", "本分句依上下文确定的适用主体", "", "予以劝阻、制止", .duty⟩
theorem rule_30b2145e9465_21 (e : Evidence) :
    review check_30b2145e9465_21 e = outcome check_30b2145e9465_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_30b2145e9465_21.context = .yes ∧ e.party check_30b2145e9465_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30b2145e9465_21.action = .yes ∧ qualification check_30b2145e9465_21 e = .yes :=
  review_iff check_30b2145e9465_21 e
example : tests check_30b2145e9465_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十四条（节选）　市、县（市、区）爱卫会应当根据国家规定，结合本地实际，建立鼠、蚊、蝇、蟑螂等病媒生物监测网络，定期开展密度控制水平监测与评估，组织集中统一的病媒生物预防控制活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52a38d29d67c_34 : Rule :=
  ⟨"市、县（市、区）爱卫会", "本分句依上下文确定的适用主体", "", "根据国家规定，结合本地实际，建立鼠、蚊、蝇、蟑螂等病媒生物监测网络，定期开展密度控制水平监测与评估，组织集中统一的病媒生物预防控制活动", .duty⟩
theorem rule_52a38d29d67c_34 (e : Evidence) :
    review check_52a38d29d67c_34 e = outcome check_52a38d29d67c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_52a38d29d67c_34.context = .yes ∧ e.party check_52a38d29d67c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52a38d29d67c_34.action = .yes ∧ qualification check_52a38d29d67c_34 e = .yes :=
  review_iff check_52a38d29d67c_34 e
example : tests check_52a38d29d67c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十六条（节选）　医疗卫生机构、学校、宾馆（旅馆、旅店）、饭店、单位食堂等人员聚集场所，粮库、集贸市场、食品生产经营流通场所、建筑工地、管道井、公共厕所、废品收购站（点）、垃圾中转站、垃圾处理场等易孳生病媒生物的场所，其经营者、管理者或者开办者应当设置和完善病媒生物预防控制设施，建立健全预防控制制度，确定专人负责预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52a38d29d67c_36 : Rule :=
  ⟨"医疗卫生机构、学校、宾馆（旅馆、旅店）、饭店、单位食堂等人员聚集场所，粮库、集贸市场、食品生产经营流通场所、建筑工地、管道井、公共厕所、废品收购站（点）、垃圾中转站、垃圾处理场等易孳生病媒生物的场所，其经营者、管理者或者开办者", "本分句依上下文确定的适用主体", "", "设置和完善病媒生物预防控制设施，建立健全预防控制制度，确定专人负责预防控制工作", .duty⟩
theorem rule_52a38d29d67c_36 (e : Evidence) :
    review check_52a38d29d67c_36 e = outcome check_52a38d29d67c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_52a38d29d67c_36.context = .yes ∧ e.party check_52a38d29d67c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52a38d29d67c_36.action = .yes ∧ qualification check_52a38d29d67c_36 e = .yes :=
  review_iff check_52a38d29d67c_36 e
example : tests check_52a38d29d67c_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第十一条（节选）　特种行业和公共场所改建、扩建营业场所，变更名称、地址、布局设施、法定代表人或者负责人，停止营业的，应当按照规定到公安机关办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2131391aadc_11 : Rule :=
  ⟨"特种行业和公共场所改建、扩建营业场所，变更名称、地址、布局设施、法定代表人或者负责人，停止营业的，", "本分句依上下文确定的适用主体", "", "按照规定到公安机关办理相关手续", .duty⟩
theorem rule_d2131391aadc_11 (e : Evidence) :
    review check_d2131391aadc_11 e = outcome check_d2131391aadc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2131391aadc_11.context = .yes ∧ e.party check_d2131391aadc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2131391aadc_11.action = .yes ∧ qualification check_d2131391aadc_11 e = .yes :=
  review_iff check_d2131391aadc_11 e
example : tests check_d2131391aadc_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第六条（节选）　五华区、盘龙区、官渡区、西山区、呈贡区和晋宁区人民政府应当在本辖区范围内规划建设不少于三个固定献血服务站。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ec540925055_6 : Rule :=
  ⟨"五华区、盘龙区、官渡区、西山区、呈贡区和晋宁区人民政府", "五华区、盘龙区、官渡区、西山区、呈贡区和晋宁区人民政府", "", "在本辖区范围内规划建设不少于三个固定献血服务站", .duty⟩
theorem rule_3ec540925055_6 (e : Evidence) :
    review check_3ec540925055_6 e = outcome check_3ec540925055_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ec540925055_6.context = .yes ∧ e.party check_3ec540925055_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ec540925055_6.action = .yes ∧ qualification check_3ec540925055_6 e = .yes :=
  review_iff check_3ec540925055_6 e
example : tests check_3ec540925055_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第十八条（节选）　持《无偿献血证》的献血者及其父母、子女、配偶在同等条件下，医疗机构应当保障其享有优先用血权利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ec540925055_18 : Rule :=
  ⟨"持《无偿献血证》的献血者及其父母、子女、配偶在同等条件下", "医疗机构", "", "保障其享有优先用血权利", .duty⟩
theorem rule_3ec540925055_18 (e : Evidence) :
    review check_3ec540925055_18 e = outcome check_3ec540925055_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ec540925055_18.context = .yes ∧ e.party check_3ec540925055_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ec540925055_18.action = .yes ∧ qualification check_3ec540925055_18 e = .yes :=
  review_iff check_3ec540925055_18 e
example : tests check_3ec540925055_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第十条（节选）　在专业技术职称评定时，应当将知识产权的数量、质量及其运用作为依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6932ab7639aa_10 : Rule :=
  ⟨"在专业技术职称评定时，", "本分句依上下文确定的适用主体", "", "将知识产权的数量、质量及其运用作为依据", .duty⟩
theorem rule_6932ab7639aa_10 (e : Evidence) :
    review check_6932ab7639aa_10 e = outcome check_6932ab7639aa_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6932ab7639aa_10.context = .yes ∧ e.party check_6932ab7639aa_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6932ab7639aa_10.action = .yes ∧ qualification check_6932ab7639aa_10 e = .yes :=
  review_iff check_6932ab7639aa_10 e
example : tests check_6932ab7639aa_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第三十七条（节选）　投标人参与招投标活动，应当向招标人书面承诺其提供的产品和服务未侵犯他人知识产权。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6932ab7639aa_37 : Rule :=
  ⟨"投标人参与招投标活动，", "本分句依上下文确定的适用主体", "", "向招标人书面承诺其提供的产品和服务未侵犯他人知识产权", .duty⟩
theorem rule_6932ab7639aa_37 (e : Evidence) :
    review check_6932ab7639aa_37 e = outcome check_6932ab7639aa_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6932ab7639aa_37.context = .yes ∧ e.party check_6932ab7639aa_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6932ab7639aa_37.action = .yes ∧ qualification check_6932ab7639aa_37 e = .yes :=
  review_iff check_6932ab7639aa_37 e
example : tests check_6932ab7639aa_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第八条（节选）　本市医疗保险统筹区内的国家机关、企业事业单位、社会团体、民办非企业等用人单位及其职工，应当参加昆明市职工基本医疗保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b32455d340b4_8 : Rule :=
  ⟨"本市医疗保险统筹区内的国家机关、企业事业单位、社会团体、民办非企业等用人单位及其职工，", "本分句依上下文确定的适用主体", "", "参加昆明市职工基本医疗保险", .duty⟩
theorem rule_b32455d340b4_8 (e : Evidence) :
    review check_b32455d340b4_8 e = outcome check_b32455d340b4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32455d340b4_8.context = .yes ∧ e.party check_b32455d340b4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32455d340b4_8.action = .yes ∧ qualification check_b32455d340b4_8 e = .yes :=
  review_iff check_b32455d340b4_8 e
example : tests check_b32455d340b4_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第十三条（节选）　中断、欠缴职工基本医疗保险费超过规定时限的，中止享受职工基本医疗保险待遇，中断、欠缴期间的基本医疗保险费可以补缴，补缴后中断期间的待遇按照有关规定执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b32455d340b4_13 : Rule :=
  ⟨"中断、欠缴职工基本医疗保险费超过规定时限的，中止享受职工基本医疗保险待遇，中断、欠缴期间的基本医疗保险费", "本分句依上下文确定的适用主体", "", "补缴，补缴后中断期间的待遇按照有关规定执行", .choice⟩
theorem rule_b32455d340b4_13 (e : Evidence) :
    review check_b32455d340b4_13 e = outcome check_b32455d340b4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32455d340b4_13.context = .yes ∧ e.party check_b32455d340b4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32455d340b4_13.action = .yes ∧ qualification check_b32455d340b4_13 e = .yes :=
  review_iff check_b32455d340b4_13 e
example : tests check_b32455d340b4_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第二十条（节选）　社会医疗保险基金管理应当坚持以收定支、收支平衡、略有结余的原则，确保基金稳定、可持续运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b32455d340b4_20 : Rule :=
  ⟨"社会医疗保险基金管理", "社会医疗保险基金管理", "", "坚持以收定支、收支平衡、略有结余的原则，确保基金稳定、可持续运行", .duty⟩
theorem rule_b32455d340b4_20 (e : Evidence) :
    review check_b32455d340b4_20 e = outcome check_b32455d340b4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32455d340b4_20.context = .yes ∧ e.party check_b32455d340b4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32455d340b4_20.action = .yes ∧ qualification check_b32455d340b4_20 e = .yes :=
  review_iff check_b32455d340b4_20 e
example : tests check_b32455d340b4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第二十七条（节选）　老年人患病住院治疗期间，其子女的用人单位应当支持护理照料，给予独生子女每年累计20天、非独生子女每年累计10天的护理时间，护理期间享受与正常工作期间相同的工资待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5e3c948f57b0_27 : Rule :=
  ⟨"老年人患病住院治疗期间", "其子女的用人单位", "", "支持护理照料，给予独生子女每年累计20天、非独生子女每年累计10天的护理时间，护理期间享受与正常工作期间相同的工资待遇", .duty⟩
theorem rule_5e3c948f57b0_27 (e : Evidence) :
    review check_5e3c948f57b0_27 e = outcome check_5e3c948f57b0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e3c948f57b0_27.context = .yes ∧ e.party check_5e3c948f57b0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e3c948f57b0_27.action = .yes ∧ qualification check_5e3c948f57b0_27 e = .yes :=
  review_iff check_5e3c948f57b0_27 e
example : tests check_5e3c948f57b0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第三十七条（节选）　重型载货汽车、中型载货汽车、挂车、轮式自行机械车、摩托车行经城市立交桥、高架桥时，除特别许可外，应当在下层道路行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbea430a187b_37 : Rule :=
  ⟨"重型载货汽车、中型载货汽车、挂车、轮式自行机械车、摩托车行经城市立交桥、高架桥时，除特别许可外，", "本分句依上下文确定的适用主体", "", "在下层道路行驶", .duty⟩
theorem rule_fbea430a187b_37 (e : Evidence) :
    review check_fbea430a187b_37 e = outcome check_fbea430a187b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbea430a187b_37.context = .yes ∧ e.party check_fbea430a187b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbea430a187b_37.action = .yes ∧ qualification check_fbea430a187b_37 e = .yes :=
  review_iff check_fbea430a187b_37 e
example : tests check_fbea430a187b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第五十二条（节选）　在容易引发道路交通拥堵的车站、机场、码头、旅游景点、商场、医院、学校周边等场所，其管理或者经营单位应当在公安机关交通管理部门的指导下，采取合理措施优化交通组织，维护场所门口及周边的交通秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbea430a187b_52 : Rule :=
  ⟨"在容易引发道路交通拥堵的车站、机场、码头、旅游景点、商场、医院、学校周边等场所", "其管理或者经营单位", "", "在公安机关交通管理部门的指导下，采取合理措施优化交通组织，维护场所门口及周边的交通秩序", .duty⟩
theorem rule_fbea430a187b_52 (e : Evidence) :
    review check_fbea430a187b_52 e = outcome check_fbea430a187b_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbea430a187b_52.context = .yes ∧ e.party check_fbea430a187b_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbea430a187b_52.action = .yes ∧ qualification check_fbea430a187b_52 e = .yes :=
  review_iff check_fbea430a187b_52 e
example : tests check_fbea430a187b_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第六十条（节选）　交通事故当事人无正当理由不接受公安机关交通管理部门调查、处理的，公安机关交通管理部门可以根据收集到的证据，在法定期限内作出交通事故认定，送达当事人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbea430a187b_60 : Rule :=
  ⟨"交通事故当事人无正当理由不接受公安机关交通管理部门调查、处理的", "公安机关交通管理部门", "", "根据收集到的证据，在法定期限内作出交通事故认定，送达当事人", .choice⟩
theorem rule_fbea430a187b_60 (e : Evidence) :
    review check_fbea430a187b_60 e = outcome check_fbea430a187b_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbea430a187b_60.context = .yes ∧ e.party check_fbea430a187b_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbea430a187b_60.action = .yes ∧ qualification check_fbea430a187b_60 e = .yes :=
  review_iff check_fbea430a187b_60 e
example : tests check_fbea430a187b_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第八十七条（节选）　交通警察在处理交通违法时，需要调查或者证据保全的，可以扣留机动车驾驶证或者车辆，待违法行为处理完毕后及时归还。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbea430a187b_87 : Rule :=
  ⟨"交通警察在处理交通违法时，需要调查或者证据保全的，", "本分句依上下文确定的适用主体", "", "扣留机动车驾驶证或者车辆，待违法行为处理完毕后及时归还", .choice⟩
theorem rule_fbea430a187b_87 (e : Evidence) :
    review check_fbea430a187b_87 e = outcome check_fbea430a187b_87.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbea430a187b_87.context = .yes ∧ e.party check_fbea430a187b_87.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbea430a187b_87.action = .yes ∧ qualification check_fbea430a187b_87 e = .yes :=
  review_iff check_fbea430a187b_87 e
example : tests check_fbea430a187b_87 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第十七条（节选）　公安、检察、审判、刑罚执行机关在执法活动中，应当遵循法定权限和程序，公开职权范围、办案程序等事项，规范执法、司法行为，落实执法、司法责任制和错案责任追究制，接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42ecadf79dfa_17 : Rule :=
  ⟨"公安、检察、审判、刑罚执行机关在执法活动中，", "本分句依上下文确定的适用主体", "", "遵循法定权限和程序，公开职权范围、办案程序等事项，规范执法、司法行为，落实执法、司法责任制和错案责任追究制，接受社会监督", .duty⟩
theorem rule_42ecadf79dfa_17 (e : Evidence) :
    review check_42ecadf79dfa_17 e = outcome check_42ecadf79dfa_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_42ecadf79dfa_17.context = .yes ∧ e.party check_42ecadf79dfa_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42ecadf79dfa_17.action = .yes ∧ qualification check_42ecadf79dfa_17 e = .yes :=
  review_iff check_42ecadf79dfa_17 e
example : tests check_42ecadf79dfa_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第七条（节选）　经开区的财政收入，除按照规定上缴国家和省、市外，应当用于经开区的建设与发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_757eb7f43d28_7 : Rule :=
  ⟨"经开区的财政收入，除按照规定上缴国家和省、市外，", "本分句依上下文确定的适用主体", "", "用于经开区的建设与发展", .duty⟩
theorem rule_757eb7f43d28_7 (e : Evidence) :
    review check_757eb7f43d28_7 e = outcome check_757eb7f43d28_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_757eb7f43d28_7.context = .yes ∧ e.party check_757eb7f43d28_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_757eb7f43d28_7.action = .yes ∧ qualification check_757eb7f43d28_7 e = .yes :=
  review_iff check_757eb7f43d28_7 e
example : tests check_757eb7f43d28_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第七条（节选）　管委会应当按照精简、高效的原则设立工作部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6603e1f86389_7 : Rule :=
  ⟨"管委会", "本分句依上下文确定的适用主体", "", "按照精简、高效的原则设立工作部门", .duty⟩
theorem rule_6603e1f86389_7 (e : Evidence) :
    review check_6603e1f86389_7 e = outcome check_6603e1f86389_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6603e1f86389_7.context = .yes ∧ e.party check_6603e1f86389_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6603e1f86389_7.action = .yes ∧ qualification check_6603e1f86389_7 e = .yes :=
  review_iff check_6603e1f86389_7 e
example : tests check_6603e1f86389_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第十三条（节选）　高新区的财政收入，除按规定上缴中央和省、市外，应当用于高新区的开发和建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6603e1f86389_13 : Rule :=
  ⟨"高新区的财政收入，除按规定上缴中央和省、市外，", "本分句依上下文确定的适用主体", "", "用于高新区的开发和建设", .duty⟩
theorem rule_6603e1f86389_13 (e : Evidence) :
    review check_6603e1f86389_13 e = outcome check_6603e1f86389_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6603e1f86389_13.context = .yes ∧ e.party check_6603e1f86389_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6603e1f86389_13.action = .yes ∧ qualification check_6603e1f86389_13 e = .yes :=
  review_iff check_6603e1f86389_13 e
example : tests check_6603e1f86389_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二十九条（节选）　取得高新区国有土地使用权的投资者，应当按照合同约定的土地用途和期限开工建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6603e1f86389_29 : Rule :=
  ⟨"取得高新区国有土地使用权的投资者，", "本分句依上下文确定的适用主体", "", "按照合同约定的土地用途和期限开工建设", .duty⟩
theorem rule_6603e1f86389_29 (e : Evidence) :
    review check_6603e1f86389_29 e = outcome check_6603e1f86389_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6603e1f86389_29.context = .yes ∧ e.party check_6603e1f86389_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6603e1f86389_29.action = .yes ∧ qualification check_6603e1f86389_29 e = .yes :=
  review_iff check_6603e1f86389_29 e
example : tests check_6603e1f86389_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
