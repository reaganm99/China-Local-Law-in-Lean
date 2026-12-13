import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第九条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a796ffe9ec2_9 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_6a796ffe9ec2_9 (e : Evidence) :
    review check_6a796ffe9ec2_9 e = outcome check_6a796ffe9ec2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a796ffe9ec2_9.context = .yes ∧ e.party check_6a796ffe9ec2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a796ffe9ec2_9.action = .yes ∧ qualification check_6a796ffe9ec2_9 e = .yes :=
  review_iff check_6a796ffe9ec2_9 e
example : tests check_6a796ffe9ec2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第十一条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a796ffe9ec2_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_6a796ffe9ec2_11 (e : Evidence) :
    review check_6a796ffe9ec2_11 e = outcome check_6a796ffe9ec2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a796ffe9ec2_11.context = .yes ∧ e.party check_6a796ffe9ec2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a796ffe9ec2_11.action = .yes ∧ qualification check_6a796ffe9ec2_11 e = .yes :=
  review_iff check_6a796ffe9ec2_11 e
example : tests check_6a796ffe9ec2_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第十四条（节选）　老旧小区、商业街区等停车供需矛盾突出的区域，其周边道路具备节假日、夜间等时段临时性停车条件的，公安机关交通管理部门可以设置时段临时性道路停车泊位，并在现场公示停放区域、停放时段等信息。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27469e382ad1_14 : Rule :=
  ⟨"老旧小区、商业街区等停车供需矛盾突出的区域，其周边道路具备节假日、夜间等时段临时性停车条件的", "公安机关交通管理部门", "", "设置时段临时性道路停车泊位，并在现场公示停放区域、停放时段等信息", .choice⟩
theorem rule_27469e382ad1_14 (e : Evidence) :
    review check_27469e382ad1_14 e = outcome check_27469e382ad1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_27469e382ad1_14.context = .yes ∧ e.party check_27469e382ad1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27469e382ad1_14.action = .yes ∧ qualification check_27469e382ad1_14 e = .yes :=
  review_iff check_27469e382ad1_14 e
example : tests check_27469e382ad1_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第二十五条（节选）　公民和组织应当忠于祖国，自觉维护国家安全、尊严和荣誉，维护国家统一和民族团结；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9cd9e1204d7_25 : Rule :=
  ⟨"公民和组织", "公民和组织", "", "忠于祖国，自觉维护国家安全、尊严和荣誉，维护国家统一和民族团结", .duty⟩
theorem rule_b9cd9e1204d7_25 (e : Evidence) :
    review check_b9cd9e1204d7_25 e = outcome check_b9cd9e1204d7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9cd9e1204d7_25.context = .yes ∧ e.party check_b9cd9e1204d7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9cd9e1204d7_25.action = .yes ∧ qualification check_b9cd9e1204d7_25 e = .yes :=
  review_iff check_b9cd9e1204d7_25 e
example : tests check_b9cd9e1204d7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第十四条（节选）　农业生产主体在全国绿色食品原料标准化生产基地范围内从事农事活动，应当按照基地农药使用清单使用农药，按照基地肥料使用准则使用化肥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93b4615cd526_14 : Rule :=
  ⟨"农业生产主体在全国绿色食品原料标准化生产基地范围内从事农事活动，", "本分句依上下文确定的适用主体", "", "按照基地农药使用清单使用农药，按照基地肥料使用准则使用化肥", .duty⟩
theorem rule_93b4615cd526_14 (e : Evidence) :
    review check_93b4615cd526_14 e = outcome check_93b4615cd526_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b4615cd526_14.context = .yes ∧ e.party check_93b4615cd526_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b4615cd526_14.action = .yes ∧ qualification check_93b4615cd526_14 e = .yes :=
  review_iff check_93b4615cd526_14 e
example : tests check_93b4615cd526_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第十七条（节选）　市、县（区）人民政府农业农村主管部门应当结合实施测土配方施肥、有机肥替代化肥、秸秆综合利用、畜禽粪污资源化利用等项目在基地内推广使用有机肥，指导社会化服务组织开展有机肥的积肥、造肥、运输和科学施用，加强有机肥生产、经营和使用常态化监管。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93b4615cd526_17 : Rule :=
  ⟨"市、县（区）人民政府农业农村主管部门", "市、县（区）人民政府农业农村主管部门", "", "结合实施测土配方施肥、有机肥替代化肥、秸秆综合利用、畜禽粪污资源化利用等项目在基地内推广使用有机肥，指导社会化服务组织开展有机肥的积肥、造肥、运输和科学施用，加强有机肥生产、经营和使用常态化监管", .duty⟩
theorem rule_93b4615cd526_17 (e : Evidence) :
    review check_93b4615cd526_17 e = outcome check_93b4615cd526_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b4615cd526_17.context = .yes ∧ e.party check_93b4615cd526_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b4615cd526_17.action = .yes ∧ qualification check_93b4615cd526_17 e = .yes :=
  review_iff check_93b4615cd526_17 e
example : tests check_93b4615cd526_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第十七条（节选）　对河岸控制区内已经建成的畜禽养殖场、养殖小区、废弃物处理场、转运站以及已有的畜禽养殖专业户应当限期迁出并恢复生态环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8eb83104e554_17 : Rule :=
  ⟨"对河岸控制区内已经建成的畜禽养殖场、养殖小区、废弃物处理场、转运站以及已有的畜禽养殖专业户", "本分句依上下文确定的适用主体", "", "限期迁出并恢复生态环境", .duty⟩
theorem rule_8eb83104e554_17 (e : Evidence) :
    review check_8eb83104e554_17 e = outcome check_8eb83104e554_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eb83104e554_17.context = .yes ∧ e.party check_8eb83104e554_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eb83104e554_17.action = .yes ∧ qualification check_8eb83104e554_17 e = .yes :=
  review_iff check_8eb83104e554_17 e
example : tests check_8eb83104e554_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四十二条（节选）　水产养殖污水排放应当符合国家和省规定的水污染排放标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8eb83104e554_42 : Rule :=
  ⟨"水产养殖污水排放", "本分句依上下文确定的适用主体", "", "符合国家和省规定的水污染排放标准", .duty⟩
theorem rule_8eb83104e554_42 (e : Evidence) :
    review check_8eb83104e554_42 e = outcome check_8eb83104e554_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eb83104e554_42.context = .yes ∧ e.party check_8eb83104e554_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eb83104e554_42.action = .yes ∧ qualification check_8eb83104e554_42 e = .yes :=
  review_iff check_8eb83104e554_42 e
example : tests check_8eb83104e554_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
