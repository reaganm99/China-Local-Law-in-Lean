import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第二十九条（节选）　如果外来的选民已经在本选区参加上一次选举的，可以继续参加选民登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85a0262c198f_29 : Rule :=
  ⟨"如果外来的选民已经在本选区参加上一次选举的，", "本分句依上下文确定的适用主体", "", "继续参加选民登记", .choice⟩
theorem rule_85a0262c198f_29 (e : Evidence) :
    review check_85a0262c198f_29 e = outcome check_85a0262c198f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_85a0262c198f_29.context = .yes ∧ e.party check_85a0262c198f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85a0262c198f_29.action = .yes ∧ qualification check_85a0262c198f_29 e = .yes :=
  review_iff check_85a0262c198f_29 e
example : tests check_85a0262c198f_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第十八条（节选）　哲学社会科学工作主管部门和哲学社会科学机构应当加强对哲学社会科学研究和学术发展的规划、组织和领导，实施哲学社会科学创新工程。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d0a2d9c3018_18 : Rule :=
  ⟨"哲学社会科学工作主管部门和哲学社会科学机构", "哲学社会科学工作主管部门和哲学社会科学机构", "", "加强对哲学社会科学研究和学术发展的规划、组织和领导，实施哲学社会科学创新工程", .duty⟩
theorem rule_2d0a2d9c3018_18 (e : Evidence) :
    review check_2d0a2d9c3018_18 e = outcome check_2d0a2d9c3018_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d0a2d9c3018_18.context = .yes ∧ e.party check_2d0a2d9c3018_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d0a2d9c3018_18.action = .yes ∧ qualification check_2d0a2d9c3018_18 e = .yes :=
  review_iff check_2d0a2d9c3018_18 e
example : tests check_2d0a2d9c3018_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第三条（节选）　土地管理应当贯彻执行十分珍惜、合理利用土地和切实保护耕地的基本国策，严格控制建设用地总量，落实土地用途管制制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ab3ca9b6267_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "贯彻执行十分珍惜、合理利用土地和切实保护耕地的基本国策，严格控制建设用地总量，落实土地用途管制制度", .duty⟩
theorem rule_9ab3ca9b6267_3 (e : Evidence) :
    review check_9ab3ca9b6267_3 e = outcome check_9ab3ca9b6267_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ab3ca9b6267_3.context = .yes ∧ e.party check_9ab3ca9b6267_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ab3ca9b6267_3.action = .yes ∧ qualification check_9ab3ca9b6267_3 e = .yes :=
  review_iff check_9ab3ca9b6267_3 e
example : tests check_9ab3ca9b6267_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第二十三条（节选）　农业农村、林业等主管部门应当指导农业生产经营者合理使用农药、兽药、肥料、饲料和饲料添加剂、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a2b1f5bf235_23 : Rule :=
  ⟨"农业农村、林业等主管部门", "农业农村、林业等主管部门", "", "指导农业生产经营者合理使用农药、兽药、肥料、饲料和饲料添加剂、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量", .duty⟩
theorem rule_0a2b1f5bf235_23 (e : Evidence) :
    review check_0a2b1f5bf235_23 e = outcome check_0a2b1f5bf235_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a2b1f5bf235_23.context = .yes ∧ e.party check_0a2b1f5bf235_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a2b1f5bf235_23.action = .yes ∧ qualification check_0a2b1f5bf235_23 e = .yes :=
  review_iff check_0a2b1f5bf235_23 e
example : tests check_0a2b1f5bf235_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十一条（节选）　对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段，县级人民政府应当及时划定为地质灾害危险区，予以公告，并在地质灾害危险区边界设立明显警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e47db444bd04_31 : Rule :=
  ⟨"对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段", "县级人民政府", "及时", "划定为地质灾害危险区，予以公告，并在地质灾害危险区边界设立明显警示标志", .duty⟩
theorem rule_e47db444bd04_31 (e : Evidence) :
    review check_e47db444bd04_31 e = outcome check_e47db444bd04_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e47db444bd04_31.context = .yes ∧ e.party check_e47db444bd04_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e47db444bd04_31.action = .yes ∧ qualification check_e47db444bd04_31 e = .yes :=
  review_iff check_e47db444bd04_31 e
example : tests check_e47db444bd04_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十三条（节选）　开发利用矿产资源应当委托具有相应资质的单位进行地质灾害危险性评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e47db444bd04_33 : Rule :=
  ⟨"开发利用矿产资源", "本分句依上下文确定的适用主体", "", "委托具有相应资质的单位进行地质灾害危险性评估", .duty⟩
theorem rule_e47db444bd04_33 (e : Evidence) :
    review check_e47db444bd04_33 e = outcome check_e47db444bd04_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e47db444bd04_33.context = .yes ∧ e.party check_e47db444bd04_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e47db444bd04_33.action = .yes ∧ qualification check_e47db444bd04_33 e = .yes :=
  review_iff check_e47db444bd04_33 e
example : tests check_e47db444bd04_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第二十八条（节选）　在实施区域性城镇体系规划的过程中，有关人民政府应当就区域基础设施和公共服务设施共建共享、生态环境保护、相邻地区的重大项目等方面的规划管理，主动进行协商，必要时由共同的上一级城乡规划主管部门会同项目主管部门组织协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29cc7912d1b1_28 : Rule :=
  ⟨"在实施区域性城镇体系规划的过程中", "有关人民政府", "", "就区域基础设施和公共服务设施共建共享、生态环境保护、相邻地区的重大项目等方面的规划管理，主动进行协商，必要时由共同的上一级城乡规划主管部门会同项目主管部门组织协调", .duty⟩
theorem rule_29cc7912d1b1_28 (e : Evidence) :
    review check_29cc7912d1b1_28 e = outcome check_29cc7912d1b1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_29cc7912d1b1_28.context = .yes ∧ e.party check_29cc7912d1b1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29cc7912d1b1_28.action = .yes ∧ qualification check_29cc7912d1b1_28 e = .yes :=
  review_iff check_29cc7912d1b1_28 e
example : tests check_29cc7912d1b1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第四十九条（节选）　建设单位或者个人在取得选址意见书一年内未办理建设项目批准或者核准文件，在取得建设用地规划许可证一年内未办理用地批准文件，在取得建设工程规划许可证、乡村建设规划许可证一年内未办理施工许可证，且未申请延期或者申请延期未获批准的，相应的选址意见书、建设用地规划许可证、建设工程规划许可证和乡村建设规划许可证失效，城乡规划主管部门应当予以注销。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29cc7912d1b1_49 : Rule :=
  ⟨"建设单位或者个人在取得选址意见书一年内未办理建设项目批准或者核准文件，在取得建设用地规划许可证一年内未办理用地批准文件，在取得建设工程规划许可证、乡村建设规划许可证一年内未办理施工许可证，且未申请延期或者申请延期未获批准的，相应的选址意见书、建设用地规划许可证、建设工程规划许可证和乡村建设规划许可证失效", "城乡规划主管部门", "", "予以注销", .duty⟩
theorem rule_29cc7912d1b1_49 (e : Evidence) :
    review check_29cc7912d1b1_49 e = outcome check_29cc7912d1b1_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_29cc7912d1b1_49.context = .yes ∧ e.party check_29cc7912d1b1_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29cc7912d1b1_49.action = .yes ∧ qualification check_29cc7912d1b1_49 e = .yes :=
  review_iff check_29cc7912d1b1_49 e
example : tests check_29cc7912d1b1_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第七十条（节选）　本条例适用范围以外区域的垃圾分类等环境卫生管理，可以依照本条例执行，具体办法由设区的市、县（市、区）根据本地实际情况制定并实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1761c1f1f33c_70 : Rule :=
  ⟨"本条例适用范围以外区域的垃圾分类等环境卫生管理，", "本分句依上下文确定的适用主体", "", "依照本条例执行，具体办法由设区的市、县（市、区）根据本地实际情况制定并实施", .choice⟩
theorem rule_1761c1f1f33c_70 (e : Evidence) :
    review check_1761c1f1f33c_70 e = outcome check_1761c1f1f33c_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_1761c1f1f33c_70.context = .yes ∧ e.party check_1761c1f1f33c_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1761c1f1f33c_70.action = .yes ∧ qualification check_1761c1f1f33c_70 e = .yes :=
  review_iff check_1761c1f1f33c_70 e
example : tests check_1761c1f1f33c_70 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第十五条（节选）　县级以上地方人民政府及其卫生健康部门应当加强基层医疗卫生机构疾病预防控制能力建设，提高其风险隐患早期识别和处置能力，发挥其疾病预防控制哨点和网底功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbe0ac9e59a3_15 : Rule :=
  ⟨"县级以上地方人民政府及其卫生健康部门", "县级以上地方人民政府及其卫生健康部门", "", "加强基层医疗卫生机构疾病预防控制能力建设，提高其风险隐患早期识别和处置能力，发挥其疾病预防控制哨点和网底功能", .duty⟩
theorem rule_cbe0ac9e59a3_15 (e : Evidence) :
    review check_cbe0ac9e59a3_15 e = outcome check_cbe0ac9e59a3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbe0ac9e59a3_15.context = .yes ∧ e.party check_cbe0ac9e59a3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbe0ac9e59a3_15.action = .yes ∧ qualification check_cbe0ac9e59a3_15 e = .yes :=
  review_iff check_cbe0ac9e59a3_15 e
example : tests check_cbe0ac9e59a3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第二十三条（节选）　基层医疗卫生机构对经评估符合条件的失能失智的老年人、残疾人、康复期患者或者其他行动不便的人员，可以提供上门治疗、随访管理、康复、护理、安宁疗护、健康指导、家庭病床等服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbe0ac9e59a3_23 : Rule :=
  ⟨"基层医疗卫生机构对经评估符合条件的失能失智的老年人、残疾人、康复期患者或者其他行动不便的人员，", "本分句依上下文确定的适用主体", "", "提供上门治疗、随访管理、康复、护理、安宁疗护、健康指导、家庭病床等服务", .choice⟩
theorem rule_cbe0ac9e59a3_23 (e : Evidence) :
    review check_cbe0ac9e59a3_23 e = outcome check_cbe0ac9e59a3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbe0ac9e59a3_23.context = .yes ∧ e.party check_cbe0ac9e59a3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbe0ac9e59a3_23.action = .yes ∧ qualification check_cbe0ac9e59a3_23 e = .yes :=
  review_iff check_cbe0ac9e59a3_23 e
example : tests check_cbe0ac9e59a3_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三十八条（节选）　现有向大气排放恶臭污染物的化工、石化、制药、制革、骨胶炼制、生物发酵、饲料加工等行业的排污单位，应当在生态环境主管部门规定的期限内采用先进的技术、工艺和设备，减少恶臭污染物排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30fd59594ff7_38 : Rule :=
  ⟨"现有向大气排放恶臭污染物的化工、石化、制药、制革、骨胶炼制、生物发酵、饲料加工等行业的排污单位，", "本分句依上下文确定的适用主体", "", "在生态环境主管部门规定的期限内采用先进的技术、工艺和设备，减少恶臭污染物排放", .duty⟩
theorem rule_30fd59594ff7_38 (e : Evidence) :
    review check_30fd59594ff7_38 e = outcome check_30fd59594ff7_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_30fd59594ff7_38.context = .yes ∧ e.party check_30fd59594ff7_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30fd59594ff7_38.action = .yes ∧ qualification check_30fd59594ff7_38 e = .yes :=
  review_iff check_30fd59594ff7_38 e
example : tests check_30fd59594ff7_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第二十二条（节选）　奖励见义勇为人员应当公开进行，将见义勇为人员名单和事迹向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e4bcff4c1f2_22 : Rule :=
  ⟨"奖励见义勇为人员", "奖励见义勇为人员", "", "公开进行，将见义勇为人员名单和事迹向社会公布", .duty⟩
theorem rule_2e4bcff4c1f2_22 (e : Evidence) :
    review check_2e4bcff4c1f2_22 e = outcome check_2e4bcff4c1f2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e4bcff4c1f2_22.context = .yes ∧ e.party check_2e4bcff4c1f2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e4bcff4c1f2_22.action = .yes ∧ qualification check_2e4bcff4c1f2_22 e = .yes :=
  review_iff check_2e4bcff4c1f2_22 e
example : tests check_2e4bcff4c1f2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第十二条（节选）　设区的市、县（市、区）、乡镇人民政府和县级以上地方人民政府工作部门的正职领导中应当有适当数量的女性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d09616cdb5f5_12 : Rule :=
  ⟨"设区的市、县（市、区）、乡镇人民政府和县级以上地方人民政府工作部门的正职领导中", "本分句依上下文确定的适用主体", "", "有适当数量的女性", .duty⟩
theorem rule_d09616cdb5f5_12 (e : Evidence) :
    review check_d09616cdb5f5_12 e = outcome check_d09616cdb5f5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09616cdb5f5_12.context = .yes ∧ e.party check_d09616cdb5f5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09616cdb5f5_12.action = .yes ∧ qualification check_d09616cdb5f5_12 e = .yes :=
  review_iff check_d09616cdb5f5_12 e
example : tests check_d09616cdb5f5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第二十五条（节选）　县级以上地方人民政府应当至少每两年组织适龄妇女进行一次乳腺癌、宫颈癌筛查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d09616cdb5f5_25 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "至少每两年组织适龄妇女进行一次乳腺癌、宫颈癌筛查", .duty⟩
theorem rule_d09616cdb5f5_25 (e : Evidence) :
    review check_d09616cdb5f5_25 e = outcome check_d09616cdb5f5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09616cdb5f5_25.context = .yes ∧ e.party check_d09616cdb5f5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09616cdb5f5_25.action = .yes ∧ qualification check_d09616cdb5f5_25 e = .yes :=
  review_iff check_d09616cdb5f5_25 e
example : tests check_d09616cdb5f5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第十四条（节选）　高级中学、中等职业学校和高等学校应当根据国家有关规定，组织学生开展军训活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13606added3b_14 : Rule :=
  ⟨"高级中学、中等职业学校和高等学校", "高级中学、中等职业学校和高等学校", "", "根据国家有关规定，组织学生开展军训活动", .duty⟩
theorem rule_13606added3b_14 (e : Evidence) :
    review check_13606added3b_14 e = outcome check_13606added3b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_13606added3b_14.context = .yes ∧ e.party check_13606added3b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13606added3b_14.action = .yes ∧ qualification check_13606added3b_14 e = .yes :=
  review_iff check_13606added3b_14 e
example : tests check_13606added3b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第十九条（节选）　卫生健康、疾病预防控制、教育、人力资源社会保障部门应当联合加强对学生营养状况的监测，建立和完善学生营养干预机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13606added3b_19 : Rule :=
  ⟨"卫生健康、疾病预防控制、教育、人力资源社会保障部门", "卫生健康、疾病预防控制、教育、人力资源社会保障部门", "", "联合加强对学生营养状况的监测，建立和完善学生营养干预机制", .duty⟩
theorem rule_13606added3b_19 (e : Evidence) :
    review check_13606added3b_19 e = outcome check_13606added3b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_13606added3b_19.context = .yes ∧ e.party check_13606added3b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13606added3b_19.action = .yes ∧ qualification check_13606added3b_19 e = .yes :=
  review_iff check_13606added3b_19 e
example : tests check_13606added3b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第二十四条（节选）　学校教学建筑，环境噪声，教室和宿舍的微小气候、采光、通风、照明等环境质量，以及文体活动器材、课桌椅的设置，应当符合国家有关标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13606added3b_24 : Rule :=
  ⟨"学校教学建筑，环境噪声，教室和宿舍的微小气候、采光、通风、照明等环境质量，以及文体活动器材、课桌椅的设置，", "本分句依上下文确定的适用主体", "", "符合国家有关标准", .duty⟩
theorem rule_13606added3b_24 (e : Evidence) :
    review check_13606added3b_24 e = outcome check_13606added3b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_13606added3b_24.context = .yes ∧ e.party check_13606added3b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13606added3b_24.action = .yes ∧ qualification check_13606added3b_24 e = .yes :=
  review_iff check_13606added3b_24 e
example : tests check_13606added3b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第三十五条（节选）　市场监督管理部门应当加强对学校食堂、学校周边食品经营者和校外供餐单位的监督管理，保障学生饮食安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13606added3b_35 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "", "加强对学校食堂、学校周边食品经营者和校外供餐单位的监督管理，保障学生饮食安全", .duty⟩
theorem rule_13606added3b_35 (e : Evidence) :
    review check_13606added3b_35 e = outcome check_13606added3b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_13606added3b_35.context = .yes ∧ e.party check_13606added3b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13606added3b_35.action = .yes ∧ qualification check_13606added3b_35 e = .yes :=
  review_iff check_13606added3b_35 e
example : tests check_13606added3b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第二十一条（节选）　生产经营单位委托培训的，应当对培训工作进行监督，保证培训质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_003a0d56f5bc_21 : Rule :=
  ⟨"生产经营单位委托培训的，", "本分句依上下文确定的适用主体", "", "对培训工作进行监督，保证培训质量", .duty⟩
theorem rule_003a0d56f5bc_21 (e : Evidence) :
    review check_003a0d56f5bc_21 e = outcome check_003a0d56f5bc_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_003a0d56f5bc_21.context = .yes ∧ e.party check_003a0d56f5bc_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_003a0d56f5bc_21.action = .yes ∧ qualification check_003a0d56f5bc_21 e = .yes :=
  review_iff check_003a0d56f5bc_21 e
example : tests check_003a0d56f5bc_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第二十九条（节选）　生产经营单位不得将危险作业委托给不具备安全生产条件或者相应资质的单位或者个人。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_003a0d56f5bc_29 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "将危险作业委托给不具备安全生产条件或者相应资质的单位或者个人", .ban⟩
theorem rule_003a0d56f5bc_29 (e : Evidence) :
    review check_003a0d56f5bc_29 e = outcome check_003a0d56f5bc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_003a0d56f5bc_29.context = .yes ∧ e.party check_003a0d56f5bc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_003a0d56f5bc_29.action = .yes ∧ qualification check_003a0d56f5bc_29 e = .yes :=
  review_iff check_003a0d56f5bc_29 e
example : tests check_003a0d56f5bc_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第三十五条（节选）　学校、科研院所、医疗卫生机构等使用危险物品的，应当建立健全危险物品安全管理制度，开展安全风险辨识评估，落实安全风险管控措施，严格危险物品使用管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_003a0d56f5bc_35 : Rule :=
  ⟨"学校、科研院所、医疗卫生机构等使用危险物品的，", "本分句依上下文确定的适用主体", "", "建立健全危险物品安全管理制度，开展安全风险辨识评估，落实安全风险管控措施，严格危险物品使用管理", .duty⟩
theorem rule_003a0d56f5bc_35 (e : Evidence) :
    review check_003a0d56f5bc_35 e = outcome check_003a0d56f5bc_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_003a0d56f5bc_35.context = .yes ∧ e.party check_003a0d56f5bc_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_003a0d56f5bc_35.action = .yes ∧ qualification check_003a0d56f5bc_35 e = .yes :=
  review_iff check_003a0d56f5bc_35 e
example : tests check_003a0d56f5bc_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第十条（节选）　凡与生活饮用水接触的供水设备所用的原材料及供水用品均不得污染水质。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2393661c19f3_10 : Rule :=
  ⟨"凡与生活饮用水接触的供水设备所用的原材料及供水用品均", "本分句依上下文确定的适用主体", "", "污染水质", .ban⟩
theorem rule_2393661c19f3_10 (e : Evidence) :
    review check_2393661c19f3_10 e = outcome check_2393661c19f3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2393661c19f3_10.context = .yes ∧ e.party check_2393661c19f3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2393661c19f3_10.action = .yes ∧ qualification check_2393661c19f3_10 e = .yes :=
  review_iff check_2393661c19f3_10 e
example : tests check_2393661c19f3_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第十一条（节选）　生活饮用水二次供水设施必须符合卫生要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2393661c19f3_11 : Rule :=
  ⟨"生活饮用水二次供水设施", "生活饮用水二次供水设施", "", "符合卫生要求", .duty⟩
theorem rule_2393661c19f3_11 (e : Evidence) :
    review check_2393661c19f3_11 e = outcome check_2393661c19f3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2393661c19f3_11.context = .yes ∧ e.party check_2393661c19f3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2393661c19f3_11.action = .yes ∧ qualification check_2393661c19f3_11 e = .yes :=
  review_iff check_2393661c19f3_11 e
example : tests check_2393661c19f3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第十九条（节选）　任何单位不得经营、使用无证产品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2393661c19f3_19 : Rule :=
  ⟨"任何单位", "任何单位", "", "经营、使用无证产品", .ban⟩
theorem rule_2393661c19f3_19 (e : Evidence) :
    review check_2393661c19f3_19 e = outcome check_2393661c19f3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2393661c19f3_19.context = .yes ∧ e.party check_2393661c19f3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2393661c19f3_19.action = .yes ∧ qualification check_2393661c19f3_19 e = .yes :=
  review_iff check_2393661c19f3_19 e
example : tests check_2393661c19f3_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第二十六条（节选）　地方各级人民政府可以采取购买服务等方式，引导社会力量参与公益性农业技术推广服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca67efd60384_26 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "", "采取购买服务等方式，引导社会力量参与公益性农业技术推广服务", .choice⟩
theorem rule_ca67efd60384_26 (e : Evidence) :
    review check_ca67efd60384_26 e = outcome check_ca67efd60384_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca67efd60384_26.context = .yes ∧ e.party check_ca67efd60384_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca67efd60384_26.action = .yes ∧ qualification check_ca67efd60384_26 e = .yes :=
  review_iff check_ca67efd60384_26 e
example : tests check_ca67efd60384_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第五条（节选）　企业、事业单位、机关、社会组织（以下统称用人单位）应当在开业或者设立之日起一年内依法建立工会组织。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c677d2a6b44_5 : Rule :=
  ⟨"企业、事业单位、机关、社会组织（以下统称用人单位）", "本分句依上下文确定的适用主体", "", "在开业或者设立之日起一年内依法建立工会组织", .duty⟩
theorem rule_7c677d2a6b44_5 (e : Evidence) :
    review check_7c677d2a6b44_5 e = outcome check_7c677d2a6b44_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c677d2a6b44_5.context = .yes ∧ e.party check_7c677d2a6b44_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c677d2a6b44_5.action = .yes ∧ qualification check_7c677d2a6b44_5 e = .yes :=
  review_iff check_7c677d2a6b44_5 e
example : tests check_7c677d2a6b44_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第十一条（节选）　依法划定的国有林业场圃、森林公园、森林和野生动物类型自然保护区（以下简称自然保护区）的面积及其界线，除了经过原批准机关同意或者依照本办法第二十条规定批准的以外，其他单位和个人不得变更。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d744c7fbe9_11 : Rule :=
  ⟨"依法划定的国有林业场圃、森林公园、森林和野生动物类型自然保护区（以下简称自然保护区）的面积及其界线，除了经过原批准机关同意或者依照本办法第二十条规定批准的以外", "其他单位和个人", "", "变更", .ban⟩
theorem rule_00d744c7fbe9_11 (e : Evidence) :
    review check_00d744c7fbe9_11 e = outcome check_00d744c7fbe9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d744c7fbe9_11.context = .yes ∧ e.party check_00d744c7fbe9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d744c7fbe9_11.action = .yes ∧ qualification check_00d744c7fbe9_11 e = .yes :=
  review_iff check_00d744c7fbe9_11 e
example : tests check_00d744c7fbe9_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第十四条（节选）　水土流失的坡地，江、河沿岸，海堤沿线，湖泊水库周围，公路、铁路两侧，应当植树、种草，分别营造水土保持林、水源涵养林、护堤林和护路林。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d744c7fbe9_14 : Rule :=
  ⟨"水土流失的坡地，江、河沿岸，海堤沿线，湖泊水库周围，公路、铁路两侧，", "本分句依上下文确定的适用主体", "", "植树、种草，分别营造水土保持林、水源涵养林、护堤林和护路林", .duty⟩
theorem rule_00d744c7fbe9_14 (e : Evidence) :
    review check_00d744c7fbe9_14 e = outcome check_00d744c7fbe9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d744c7fbe9_14.context = .yes ∧ e.party check_00d744c7fbe9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d744c7fbe9_14.action = .yes ∧ qualification check_00d744c7fbe9_14 e = .yes :=
  review_iff check_00d744c7fbe9_14 e
example : tests check_00d744c7fbe9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第八条（节选）　从事婚前医学检查的医疗保健机构应当按照规定免费提供婚前医学检查，建立健康档案，并承担相应的保密责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74545fd0383b_8 : Rule :=
  ⟨"从事婚前医学检查的医疗保健机构", "从事婚前医学检查的医疗保健机构", "", "按照规定免费提供婚前医学检查，建立健康档案，并承担相应的保密责任", .duty⟩
theorem rule_74545fd0383b_8 (e : Evidence) :
    review check_74545fd0383b_8 e = outcome check_74545fd0383b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_74545fd0383b_8.context = .yes ∧ e.party check_74545fd0383b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74545fd0383b_8.action = .yes ∧ qualification check_74545fd0383b_8 e = .yes :=
  review_iff check_74545fd0383b_8 e
example : tests check_74545fd0383b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第九条（节选）　医疗保健机构应当向接受婚前医学检查的当事人出具婚前医学检查证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74545fd0383b_9 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "向接受婚前医学检查的当事人出具婚前医学检查证明", .duty⟩
theorem rule_74545fd0383b_9 (e : Evidence) :
    review check_74545fd0383b_9 e = outcome check_74545fd0383b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_74545fd0383b_9.context = .yes ∧ e.party check_74545fd0383b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74545fd0383b_9.action = .yes ∧ qualification check_74545fd0383b_9 e = .yes :=
  review_iff check_74545fd0383b_9 e
example : tests check_74545fd0383b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三条（节选）　苏台两地开展经济文化交流合作，应当坚持一个中国原则和“九二共识”，以两岸同胞福祉为依归，助力两岸关系和平发展、融合发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d012392b9e7c_3 : Rule :=
  ⟨"苏台两地开展经济文化交流合作，", "本分句依上下文确定的适用主体", "", "坚持一个中国原则和“九二共识”，以两岸同胞福祉为依归，助力两岸关系和平发展、融合发展", .duty⟩
theorem rule_d012392b9e7c_3 (e : Evidence) :
    review check_d012392b9e7c_3 e = outcome check_d012392b9e7c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d012392b9e7c_3.context = .yes ∧ e.party check_d012392b9e7c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d012392b9e7c_3.action = .yes ∧ qualification check_d012392b9e7c_3 e = .yes :=
  review_iff check_d012392b9e7c_3 e
example : tests check_d012392b9e7c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第三十二条（节选）　县级以上地方人民政府及其有关部门应当培育服务就业创业的社会组织，通过政府购买服务的方式支持社会组织为创业者提供创业信息推介、创业培训等服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_496d2491ef89_32 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门", "县级以上地方人民政府及其有关部门", "", "培育服务就业创业的社会组织，通过政府购买服务的方式支持社会组织为创业者提供创业信息推介、创业培训等服务", .duty⟩
theorem rule_496d2491ef89_32 (e : Evidence) :
    review check_496d2491ef89_32 e = outcome check_496d2491ef89_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_496d2491ef89_32.context = .yes ∧ e.party check_496d2491ef89_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_496d2491ef89_32.action = .yes ∧ qualification check_496d2491ef89_32 e = .yes :=
  review_iff check_496d2491ef89_32 e
example : tests check_496d2491ef89_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第六条（节选）　制定规章制度应当听取本单位职工代表大会（职工大会）或者工会组织的意见，并及时在本单位公布，告知本单位全体劳动者。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3a48a7636af6_6 : Rule :=
  ⟨"制定规章制度", "制定规章制度", "", "听取本单位职工代表大会（职工大会）或者工会组织的意见，并及时在本单位公布，告知本单位全体劳动者", .duty⟩
theorem rule_3a48a7636af6_6 (e : Evidence) :
    review check_3a48a7636af6_6 e = outcome check_3a48a7636af6_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a48a7636af6_6.context = .yes ∧ e.party check_3a48a7636af6_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a48a7636af6_6.action = .yes ∧ qualification check_3a48a7636af6_6 e = .yes :=
  review_iff check_3a48a7636af6_6 e
example : tests check_3a48a7636af6_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第二十七条（节选）　病假工资、疾病救济费不得低于当地最低工资标准的百分之八十。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3a48a7636af6_27 : Rule :=
  ⟨"病假工资、疾病救济费", "本分句依上下文确定的适用主体", "", "低于当地最低工资标准的百分之八十", .ban⟩
theorem rule_3a48a7636af6_27 (e : Evidence) :
    review check_3a48a7636af6_27 e = outcome check_3a48a7636af6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a48a7636af6_27.context = .yes ∧ e.party check_3a48a7636af6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a48a7636af6_27.action = .yes ∧ qualification check_3a48a7636af6_27 e = .yes :=
  review_iff check_3a48a7636af6_27 e
example : tests check_3a48a7636af6_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第十二条（节选）　广告中不得使用“国家级”“最高级”“最佳”以及其他词义相同、类似的用语，直接或者间接地介绍所推销的商品或者服务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48cf6f57df5d_12 : Rule :=
  ⟨"广告中", "本分句依上下文确定的适用主体", "", "使用“国家级”“最高级”“最佳”以及其他词义相同、类似的用语，直接或者间接地介绍所推销的商品或者服务", .ban⟩
theorem rule_48cf6f57df5d_12 (e : Evidence) :
    review check_48cf6f57df5d_12 e = outcome check_48cf6f57df5d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_48cf6f57df5d_12.context = .yes ∧ e.party check_48cf6f57df5d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48cf6f57df5d_12.action = .yes ∧ qualification check_48cf6f57df5d_12 e = .yes :=
  review_iff check_48cf6f57df5d_12 e
example : tests check_48cf6f57df5d_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第十六条（节选）　设计承包人提供的设计文件应当注明选用的建筑材料、构配件和设备的规程、型号、性能等技术指标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c8035c2d78a_16 : Rule :=
  ⟨"设计承包人提供的设计文件", "设计承包人提供的设计文件", "", "注明选用的建筑材料、构配件和设备的规程、型号、性能等技术指标", .duty⟩
theorem rule_1c8035c2d78a_16 (e : Evidence) :
    review check_1c8035c2d78a_16 e = outcome check_1c8035c2d78a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c8035c2d78a_16.context = .yes ∧ e.party check_1c8035c2d78a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c8035c2d78a_16.action = .yes ∧ qualification check_1c8035c2d78a_16 e = .yes :=
  review_iff check_1c8035c2d78a_16 e
example : tests check_1c8035c2d78a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第五条（节选）　机关、团体、企业事业组织和乡镇人民政府（街道办事处）应当根据县（市、区）人民政府的安排和要求，办理本单位和本区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53d5586fa099_5 : Rule :=
  ⟨"机关、团体、企业事业组织和乡镇人民政府（街道办事处）", "本分句依上下文确定的适用主体", "", "根据县（市、区）人民政府的安排和要求，办理本单位和本区域的征兵工作", .duty⟩
theorem rule_53d5586fa099_5 (e : Evidence) :
    review check_53d5586fa099_5 e = outcome check_53d5586fa099_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_53d5586fa099_5.context = .yes ∧ e.party check_53d5586fa099_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53d5586fa099_5.action = .yes ∧ qualification check_53d5586fa099_5 e = .yes :=
  review_iff check_53d5586fa099_5 e
example : tests check_53d5586fa099_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第十八条（节选）　征收补偿安置时，应当将士兵计入家庭人数；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53d5586fa099_18 : Rule :=
  ⟨"征收补偿安置时，", "本分句依上下文确定的适用主体", "", "将士兵计入家庭人数", .duty⟩
theorem rule_53d5586fa099_18 (e : Evidence) :
    review check_53d5586fa099_18 e = outcome check_53d5586fa099_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_53d5586fa099_18.context = .yes ∧ e.party check_53d5586fa099_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53d5586fa099_18.action = .yes ∧ qualification check_53d5586fa099_18 e = .yes :=
  review_iff check_53d5586fa099_18 e
example : tests check_53d5586fa099_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第六十九条（节选）　招标投标行政监督部门进行监督检查、处理投诉和查处招标投标违法行为时，对涉及的专业性或者技术性问题，可以要求原评标委员会复核说明，组织专家进行论证，或者组织召开听证会。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f012bf1d8d5_69 : Rule :=
  ⟨"招标投标行政监督部门进行监督检查、处理投诉和查处招标投标违法行为时，对涉及的专业性或者技术性问题，", "本分句依上下文确定的适用主体", "", "要求原评标委员会复核说明，组织专家进行论证，或者组织召开听证会", .choice⟩
theorem rule_1f012bf1d8d5_69 (e : Evidence) :
    review check_1f012bf1d8d5_69 e = outcome check_1f012bf1d8d5_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f012bf1d8d5_69.context = .yes ∧ e.party check_1f012bf1d8d5_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f012bf1d8d5_69.action = .yes ∧ qualification check_1f012bf1d8d5_69 e = .yes :=
  review_iff check_1f012bf1d8d5_69 e
example : tests check_1f012bf1d8d5_69 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第十一条（节选）　长三角区域社会保障卡持卡人可以按照规定凭社会保障卡办理就业创业、劳动关系、人才人事等人力资源业务和养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0f37e75dc86_11 : Rule :=
  ⟨"长三角区域社会保障卡持卡人", "本分句依上下文确定的适用主体", "", "按照规定凭社会保障卡办理就业创业、劳动关系、人才人事等人力资源业务和养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务", .choice⟩
theorem rule_a0f37e75dc86_11 (e : Evidence) :
    review check_a0f37e75dc86_11 e = outcome check_a0f37e75dc86_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f37e75dc86_11.context = .yes ∧ e.party check_a0f37e75dc86_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f37e75dc86_11.action = .yes ∧ qualification check_a0f37e75dc86_11 e = .yes :=
  review_iff check_a0f37e75dc86_11 e
example : tests check_a0f37e75dc86_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第三十条（节选）　教育督导机构对学校实施教育督导，应当根据督导中发现的问题，结合学校类型、办学特点等，提出有针对性的督导建议，引导学校遵循教育规律、提高教育教学质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_762e8b9b192b_30 : Rule :=
  ⟨"教育督导机构对学校实施教育督导，", "本分句依上下文确定的适用主体", "", "根据督导中发现的问题，结合学校类型、办学特点等，提出有针对性的督导建议，引导学校遵循教育规律、提高教育教学质量", .duty⟩
theorem rule_762e8b9b192b_30 (e : Evidence) :
    review check_762e8b9b192b_30 e = outcome check_762e8b9b192b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_762e8b9b192b_30.context = .yes ∧ e.party check_762e8b9b192b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_762e8b9b192b_30.action = .yes ∧ qualification check_762e8b9b192b_30 e = .yes :=
  review_iff check_762e8b9b192b_30 e
example : tests check_762e8b9b192b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第七十四条（节选）　本省应当加强数字人才建设，将数字经济领域引进的高层次、高技能以及紧缺人才纳入人才支持政策范围，为其在职称评定、住房、落户、医疗以及配偶就业、子女入学等方面提供支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbaa91550a49_74 : Rule :=
  ⟨"本省", "本分句依上下文确定的适用主体", "", "加强数字人才建设，将数字经济领域引进的高层次、高技能以及紧缺人才纳入人才支持政策范围，为其在职称评定、住房、落户、医疗以及配偶就业、子女入学等方面提供支持", .duty⟩
theorem rule_fbaa91550a49_74 (e : Evidence) :
    review check_fbaa91550a49_74 e = outcome check_fbaa91550a49_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbaa91550a49_74.context = .yes ∧ e.party check_fbaa91550a49_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbaa91550a49_74.action = .yes ∧ qualification check_fbaa91550a49_74 e = .yes :=
  review_iff check_fbaa91550a49_74 e
example : tests check_fbaa91550a49_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十六条（节选）　省人民政府、有关部门应当完善数据产业技术创新体系和共性基础技术供给体系，推进数据领域技术进步和成果转化，推动先进技术产业化应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b8312be9606_46 : Rule :=
  ⟨"省人民政府、有关部门", "省人民政府、有关部门", "", "完善数据产业技术创新体系和共性基础技术供给体系，推进数据领域技术进步和成果转化，推动先进技术产业化应用", .duty⟩
theorem rule_6b8312be9606_46 (e : Evidence) :
    review check_6b8312be9606_46 e = outcome check_6b8312be9606_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b8312be9606_46.context = .yes ∧ e.party check_6b8312be9606_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b8312be9606_46.action = .yes ∧ qualification check_6b8312be9606_46 e = .yes :=
  review_iff check_6b8312be9606_46 e
example : tests check_6b8312be9606_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第三十七条（节选）　利用珍贵文物举办流动展览或者利用文物举办大型活动的，应当报展览地县级以上文物行政部门备案，并按照有关规定向公安机关提出申请，接受文物部门、公安机关的检查、监督、指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42e7901bd425_37 : Rule :=
  ⟨"利用珍贵文物举办流动展览或者利用文物举办大型活动的，", "本分句依上下文确定的适用主体", "", "报展览地县级以上文物行政部门备案，并按照有关规定向公安机关提出申请，接受文物部门、公安机关的检查、监督、指导", .duty⟩
theorem rule_42e7901bd425_37 (e : Evidence) :
    review check_42e7901bd425_37 e = outcome check_42e7901bd425_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_42e7901bd425_37.context = .yes ∧ e.party check_42e7901bd425_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42e7901bd425_37.action = .yes ∧ qualification check_42e7901bd425_37 e = .yes :=
  review_iff check_42e7901bd425_37 e
example : tests check_42e7901bd425_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二十六条（节选）　无线电管理部门及其派出机构、无线电监测机构的工作人员应当对履行职责过程中知悉的通信秘密和无线电信号保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2af60b177f9_26 : Rule :=
  ⟨"无线电管理部门及其派出机构、无线电监测机构的工作人员", "无线电管理部门及其派出机构、无线电监测机构的工作人员", "", "对履行职责过程中知悉的通信秘密和无线电信号保密", .duty⟩
theorem rule_e2af60b177f9_26 (e : Evidence) :
    review check_e2af60b177f9_26 e = outcome check_e2af60b177f9_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2af60b177f9_26.context = .yes ∧ e.party check_e2af60b177f9_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2af60b177f9_26.action = .yes ∧ qualification check_e2af60b177f9_26 e = .yes :=
  review_iff check_e2af60b177f9_26 e
example : tests check_e2af60b177f9_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二十八条（节选）　无线电管理部门应当加强与广播电视、通信管理、民航、海事、铁路等部门和单位的协作联动，完善技术标准和监管规则，提高快速响应和干扰查处能力，统筹做好重点频率、重要设施、重大活动和重要时期的无线电安全保障工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2af60b177f9_28 : Rule :=
  ⟨"无线电管理部门", "无线电管理部门", "", "加强与广播电视、通信管理、民航、海事、铁路等部门和单位的协作联动，完善技术标准和监管规则，提高快速响应和干扰查处能力，统筹做好重点频率、重要设施、重大活动和重要时期的无线电安全保障工作", .duty⟩
theorem rule_e2af60b177f9_28 (e : Evidence) :
    review check_e2af60b177f9_28 e = outcome check_e2af60b177f9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2af60b177f9_28.context = .yes ∧ e.party check_e2af60b177f9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2af60b177f9_28.action = .yes ∧ qualification check_e2af60b177f9_28 e = .yes :=
  review_iff check_e2af60b177f9_28 e
example : tests check_e2af60b177f9_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第二十三条（节选）　在用机动车应当按照国家和省有关规定，定期到机动车排放检验机构进行排放检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8efdf5b0b9d4_23 : Rule :=
  ⟨"在用机动车", "本分句依上下文确定的适用主体", "", "按照国家和省有关规定，定期到机动车排放检验机构进行排放检验", .duty⟩
theorem rule_8efdf5b0b9d4_23 (e : Evidence) :
    review check_8efdf5b0b9d4_23 e = outcome check_8efdf5b0b9d4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8efdf5b0b9d4_23.context = .yes ∧ e.party check_8efdf5b0b9d4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8efdf5b0b9d4_23.action = .yes ∧ qualification check_8efdf5b0b9d4_23 e = .yes :=
  review_iff check_8efdf5b0b9d4_23 e
example : tests check_8efdf5b0b9d4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第二十八条（节选）　机动车排放检验设备供应厂商或者代理商应当销售符合标准、规范的检验设备及配套软件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8efdf5b0b9d4_28 : Rule :=
  ⟨"机动车排放检验设备供应厂商或者代理商", "本分句依上下文确定的适用主体", "", "销售符合标准、规范的检验设备及配套软件", .duty⟩
theorem rule_8efdf5b0b9d4_28 (e : Evidence) :
    review check_8efdf5b0b9d4_28 e = outcome check_8efdf5b0b9d4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8efdf5b0b9d4_28.context = .yes ∧ e.party check_8efdf5b0b9d4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8efdf5b0b9d4_28.action = .yes ∧ qualification check_8efdf5b0b9d4_28 e = .yes :=
  review_iff check_8efdf5b0b9d4_28 e
example : tests check_8efdf5b0b9d4_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第二十一条（节选）　开展植树、造林、绿化应当坚持适地适树，选用良种壮苗，优先使用乡土植物，提倡混交栽植模式，合理配置树种，避免营造大面积纯林。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e69e766c658f_21 : Rule :=
  ⟨"开展植树、造林、绿化", "本分句依上下文确定的适用主体", "", "坚持适地适树，选用良种壮苗，优先使用乡土植物，提倡混交栽植模式，合理配置树种，避免营造大面积纯林", .duty⟩
theorem rule_e69e766c658f_21 (e : Evidence) :
    review check_e69e766c658f_21 e = outcome check_e69e766c658f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e69e766c658f_21.context = .yes ∧ e.party check_e69e766c658f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e69e766c658f_21.action = .yes ∧ qualification check_e69e766c658f_21 e = .yes :=
  review_iff check_e69e766c658f_21 e
example : tests check_e69e766c658f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第三十五条（节选）　县域范围内发生松材线虫病的，在松材线虫病疫区（疫点）划定公布之前，该区域内松属植物及其制品不得调入其他松属植物分布区域。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e69e766c658f_35 : Rule :=
  ⟨"县域范围内发生松材线虫病的，在松材线虫病疫区（疫点）划定公布之前，该区域内松属植物及其制品", "本分句依上下文确定的适用主体", "", "调入其他松属植物分布区域", .ban⟩
theorem rule_e69e766c658f_35 (e : Evidence) :
    review check_e69e766c658f_35 e = outcome check_e69e766c658f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e69e766c658f_35.context = .yes ∧ e.party check_e69e766c658f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e69e766c658f_35.action = .yes ∧ qualification check_e69e766c658f_35 e = .yes :=
  review_iff check_e69e766c658f_35 e
example : tests check_e69e766c658f_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第四十一条（节选）　林业经营者、管理者应当加强林业植物抚育管理，采取有效措施保护其经营管理范围内的有益生物，及时消除虫害、清除严重感染的林业植物，改善林业植物生长环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e69e766c658f_41 : Rule :=
  ⟨"林业经营者、管理者", "本分句依上下文确定的适用主体", "", "加强林业植物抚育管理，采取有效措施保护其经营管理范围内的有益生物，及时消除虫害、清除严重感染的林业植物，改善林业植物生长环境", .duty⟩
theorem rule_e69e766c658f_41 (e : Evidence) :
    review check_e69e766c658f_41 e = outcome check_e69e766c658f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e69e766c658f_41.context = .yes ∧ e.party check_e69e766c658f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e69e766c658f_41.action = .yes ∧ qualification check_e69e766c658f_41 e = .yes :=
  review_iff check_e69e766c658f_41 e
example : tests check_e69e766c658f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第二十三条（节选）　承担核事故应急环境监测、通信保障、医疗救护、辐射防护、交通运输等任务的单位，应当依据核事故应急预案落实责任人员，做好各类技术、物资准备工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_933d4736365f_23 : Rule :=
  ⟨"承担核事故应急环境监测、通信保障、医疗救护、辐射防护、交通运输等任务的单位，", "本分句依上下文确定的适用主体", "", "依据核事故应急预案落实责任人员，做好各类技术、物资准备工作", .duty⟩
theorem rule_933d4736365f_23 (e : Evidence) :
    review check_933d4736365f_23 e = outcome check_933d4736365f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_933d4736365f_23.context = .yes ∧ e.party check_933d4736365f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_933d4736365f_23.action = .yes ∧ qualification check_933d4736365f_23 e = .yes :=
  review_iff check_933d4736365f_23 e
example : tests check_933d4736365f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第二十八条（节选）　省核应急委员会接到核事故情况报告后，应当按照省核事故应急预案立即采取相应的对策和措施，并按照规定向国务院指定的部门和省人民政府报告，根据需要向相邻地区通报核事故信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_933d4736365f_28 : Rule :=
  ⟨"省核应急委员会接到核事故情况报告后，", "本分句依上下文确定的适用主体", "", "按照省核事故应急预案立即采取相应的对策和措施，并按照规定向国务院指定的部门和省人民政府报告，根据需要向相邻地区通报核事故信息", .duty⟩
theorem rule_933d4736365f_28 (e : Evidence) :
    review check_933d4736365f_28 e = outcome check_933d4736365f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_933d4736365f_28.context = .yes ∧ e.party check_933d4736365f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_933d4736365f_28.action = .yes ∧ qualification check_933d4736365f_28 e = .yes :=
  review_iff check_933d4736365f_28 e
example : tests check_933d4736365f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第二十九条（节选）　在紧急情况下，省核应急委员会可以先行决定进入核事故场外应急状态，并立即向国务院指定的部门和省人民政府报告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_933d4736365f_29 : Rule :=
  ⟨"在紧急情况下", "省核应急委员会", "", "先行决定进入核事故场外应急状态，并立即向国务院指定的部门和省人民政府报告", .choice⟩
theorem rule_933d4736365f_29 (e : Evidence) :
    review check_933d4736365f_29 e = outcome check_933d4736365f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_933d4736365f_29.context = .yes ∧ e.party check_933d4736365f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_933d4736365f_29.action = .yes ∧ qualification check_933d4736365f_29 e = .yes :=
  review_iff check_933d4736365f_29 e
example : tests check_933d4736365f_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十条（节选）　进入核事故应急待命状态时启动四级响应，省核应急委员会办公室应当保持与核电厂营运单位、相关部门和单位的不间断联络，注意公众沟通，视情况组织部分核事故应急专业队伍进入待命状态。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_933d4736365f_30 : Rule :=
  ⟨"进入核事故应急待命状态时启动四级响应，省核应急委员会办公室", "本分句依上下文确定的适用主体", "", "保持与核电厂营运单位、相关部门和单位的不间断联络，注意公众沟通，视情况组织部分核事故应急专业队伍进入待命状态", .duty⟩
theorem rule_933d4736365f_30 (e : Evidence) :
    review check_933d4736365f_30 e = outcome check_933d4736365f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_933d4736365f_30.context = .yes ∧ e.party check_933d4736365f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_933d4736365f_30.action = .yes ∧ qualification check_933d4736365f_30 e = .yes :=
  review_iff check_933d4736365f_30 e
example : tests check_933d4736365f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第十二条（节选）　档案工作人员应当忠于职守，遵守纪律，保守秘密；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65364a9ef3d4_12 : Rule :=
  ⟨"档案工作人员", "档案工作人员", "", "忠于职守，遵守纪律，保守秘密", .duty⟩
theorem rule_65364a9ef3d4_12 (e : Evidence) :
    review check_65364a9ef3d4_12 e = outcome check_65364a9ef3d4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_65364a9ef3d4_12.context = .yes ∧ e.party check_65364a9ef3d4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65364a9ef3d4_12.action = .yes ∧ qualification check_65364a9ef3d4_12 e = .yes :=
  review_iff check_65364a9ef3d4_12 e
example : tests check_65364a9ef3d4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第二十二条（节选）　确需委托同一检验检测机构承担抽样和检验检测任务的，除现场检验检测外，抽样人员不得承担其抽样样品的检验检测任务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8e7e3acf88d_22 : Rule :=
  ⟨"确需委托同一检验检测机构承担抽样和检验检测任务的，除现场检验检测外", "抽样人员", "", "承担其抽样样品的检验检测任务", .ban⟩
theorem rule_b8e7e3acf88d_22 (e : Evidence) :
    review check_b8e7e3acf88d_22 e = outcome check_b8e7e3acf88d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8e7e3acf88d_22.context = .yes ∧ e.party check_b8e7e3acf88d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8e7e3acf88d_22.action = .yes ∧ qualification check_b8e7e3acf88d_22 e = .yes :=
  review_iff check_b8e7e3acf88d_22 e
example : tests check_b8e7e3acf88d_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第三十七条（节选）　县级以上地方人民政府和有关部门应当将符合条件的检验检测服务业高层次人才纳入相关人才支持计划和人才项目，加强高层次人才培育引进，建立行业人才库，组织开展高层次人才研修和学术交流。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8e7e3acf88d_37 : Rule :=
  ⟨"县级以上地方人民政府和有关部门", "县级以上地方人民政府和有关部门", "", "将符合条件的检验检测服务业高层次人才纳入相关人才支持计划和人才项目，加强高层次人才培育引进，建立行业人才库，组织开展高层次人才研修和学术交流", .duty⟩
theorem rule_b8e7e3acf88d_37 (e : Evidence) :
    review check_b8e7e3acf88d_37 e = outcome check_b8e7e3acf88d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8e7e3acf88d_37.context = .yes ∧ e.party check_b8e7e3acf88d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8e7e3acf88d_37.action = .yes ∧ qualification check_b8e7e3acf88d_37 e = .yes :=
  review_iff check_b8e7e3acf88d_37 e
example : tests check_b8e7e3acf88d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第十八条（节选）　丧事承办人应当及时通知殡仪馆、殡仪服务站接运遗体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13b1277af2ef_18 : Rule :=
  ⟨"丧事承办人", "本分句依上下文确定的适用主体", "及时", "通知殡仪馆、殡仪服务站接运遗体", .duty⟩
theorem rule_13b1277af2ef_18 (e : Evidence) :
    review check_13b1277af2ef_18 e = outcome check_13b1277af2ef_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_13b1277af2ef_18.context = .yes ∧ e.party check_13b1277af2ef_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13b1277af2ef_18.action = .yes ∧ qualification check_13b1277af2ef_18 e = .yes :=
  review_iff check_13b1277af2ef_18 e
example : tests check_13b1277af2ef_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第二十三条（节选）　在运输机场地区散发广告、宣传品，开展募捐活动，拍摄影视片，或者举办展销会、促销会、文娱、体育等活动，应当征得机场管理机构同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7995fee0d640_23 : Rule :=
  ⟨"在运输机场地区散发广告、宣传品，开展募捐活动，拍摄影视片，或者举办展销会、促销会、文娱、体育等活动，", "本分句依上下文确定的适用主体", "", "征得机场管理机构同意", .duty⟩
theorem rule_7995fee0d640_23 (e : Evidence) :
    review check_7995fee0d640_23 e = outcome check_7995fee0d640_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7995fee0d640_23.context = .yes ∧ e.party check_7995fee0d640_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7995fee0d640_23.action = .yes ∧ qualification check_7995fee0d640_23 e = .yes :=
  review_iff check_7995fee0d640_23 e
example : tests check_7995fee0d640_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第三十条（节选）　对可能影响飞行安全的高大建筑物或者设施，其所有者应当按照国家有关规定设置航空障碍灯和障碍物标志，并使其保持正常状态。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7995fee0d640_30 : Rule :=
  ⟨"对可能影响飞行安全的高大建筑物或者设施", "其所有者", "", "按照国家有关规定设置航空障碍灯和障碍物标志，并使其保持正常状态", .duty⟩
theorem rule_7995fee0d640_30 (e : Evidence) :
    review check_7995fee0d640_30 e = outcome check_7995fee0d640_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7995fee0d640_30.context = .yes ∧ e.party check_7995fee0d640_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7995fee0d640_30.action = .yes ∧ qualification check_7995fee0d640_30 e = .yes :=
  review_iff check_7995fee0d640_30 e
example : tests check_7995fee0d640_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第四十四条（节选）　有关部门应当依法加强民用无人机、滑翔机、动力伞、飞艇、热气球、航空模型等低空慢速小型飞行器的升空、飞行等活动的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7995fee0d640_44 : Rule :=
  ⟨"有关部门", "有关部门", "依法", "加强民用无人机、滑翔机、动力伞、飞艇、热气球、航空模型等低空慢速小型飞行器的升空、飞行等活动的监督管理", .duty⟩
theorem rule_7995fee0d640_44 (e : Evidence) :
    review check_7995fee0d640_44 e = outcome check_7995fee0d640_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_7995fee0d640_44.context = .yes ∧ e.party check_7995fee0d640_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7995fee0d640_44.action = .yes ∧ qualification check_7995fee0d640_44 e = .yes :=
  review_iff check_7995fee0d640_44 e
example : tests check_7995fee0d640_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第四十条（节选）　行政机关办理政务服务事项，应当运用数字化、信息化、智能化手段，优化办理流程，简化办理环节，减少申请材料，缩短办理时限，降低制度性交易成本，为民营经济组织提供稳定、公平、透明、可预期的服务环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4db926376db4_40 : Rule :=
  ⟨"行政机关办理政务服务事项，", "本分句依上下文确定的适用主体", "", "运用数字化、信息化、智能化手段，优化办理流程，简化办理环节，减少申请材料，缩短办理时限，降低制度性交易成本，为民营经济组织提供稳定、公平、透明、可预期的服务环境", .duty⟩
theorem rule_4db926376db4_40 (e : Evidence) :
    review check_4db926376db4_40 e = outcome check_4db926376db4_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_4db926376db4_40.context = .yes ∧ e.party check_4db926376db4_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4db926376db4_40.action = .yes ∧ qualification check_4db926376db4_40 e = .yes :=
  review_iff check_4db926376db4_40 e
example : tests check_4db926376db4_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第四十七条（节选）　县级以上地方人民政府以及有关部门应当在国际市场开拓等方面加强对民营经济组织的指导和服务，提供通关、税费缴纳、支付结算等方面的便利，通过支持参加境外展览展销、组织商务洽谈、开拓线上展会、帮助拓展境外营销网络、畅通跨境电商服务等方式，为民营经济组织搭建对外展示、交易、交流、合作平台，引导和支持民营经济组织发展对外贸易。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4db926376db4_47 : Rule :=
  ⟨"县级以上地方人民政府以及有关部门", "县级以上地方人民政府以及有关部门", "", "在国际市场开拓等方面加强对民营经济组织的指导和服务，提供通关、税费缴纳、支付结算等方面的便利，通过支持参加境外展览展销、组织商务洽谈、开拓线上展会、帮助拓展境外营销网络、畅通跨境电商服务等方式，为民营经济组织搭建对外展示、交易、交流、合作平台，引导和支持民营经济组织发展对外贸易", .duty⟩
theorem rule_4db926376db4_47 (e : Evidence) :
    review check_4db926376db4_47 e = outcome check_4db926376db4_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_4db926376db4_47.context = .yes ∧ e.party check_4db926376db4_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4db926376db4_47.action = .yes ∧ qualification check_4db926376db4_47 e = .yes :=
  review_iff check_4db926376db4_47 e
example : tests check_4db926376db4_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第十六条（节选）　县级以上地方人民政府及有关部门在组织抵御重、特大气象灾害时，应当根据灾害危害程度采取停工、停业、停课、停运、交通管制等必要的紧急措施，动员社会力量抵御重、特大气象灾害，避免和减轻人民生命财产损失。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4eaed6f18972_16 : Rule :=
  ⟨"县级以上地方人民政府及有关部门在组织抵御重、特大气象灾害时，", "本分句依上下文确定的适用主体", "", "根据灾害危害程度采取停工、停业、停课、停运、交通管制等必要的紧急措施，动员社会力量抵御重、特大气象灾害，避免和减轻人民生命财产损失", .duty⟩
theorem rule_4eaed6f18972_16 (e : Evidence) :
    review check_4eaed6f18972_16 e = outcome check_4eaed6f18972_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4eaed6f18972_16.context = .yes ∧ e.party check_4eaed6f18972_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4eaed6f18972_16.action = .yes ∧ qualification check_4eaed6f18972_16 e = .yes :=
  review_iff check_4eaed6f18972_16 e
example : tests check_4eaed6f18972_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第十四条（节选）　乡镇渡口的经营者或者设置者，应当在渡船上配备必要的消防和救生设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ff3dfd51d73_14 : Rule :=
  ⟨"乡镇渡口的经营者或者设置者，", "本分句依上下文确定的适用主体", "", "在渡船上配备必要的消防和救生设施", .duty⟩
theorem rule_0ff3dfd51d73_14 (e : Evidence) :
    review check_0ff3dfd51d73_14 e = outcome check_0ff3dfd51d73_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff3dfd51d73_14.context = .yes ∧ e.party check_0ff3dfd51d73_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff3dfd51d73_14.action = .yes ∧ qualification check_0ff3dfd51d73_14 e = .yes :=
  review_iff check_0ff3dfd51d73_14 e
example : tests check_0ff3dfd51d73_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第十九条（节选）　有关部门应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ff3dfd51d73_19 : Rule :=
  ⟨"有关部门", "有关部门", "", "予以配合", .duty⟩
theorem rule_0ff3dfd51d73_19 (e : Evidence) :
    review check_0ff3dfd51d73_19 e = outcome check_0ff3dfd51d73_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff3dfd51d73_19.context = .yes ∧ e.party check_0ff3dfd51d73_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff3dfd51d73_19.action = .yes ∧ qualification check_0ff3dfd51d73_19 e = .yes :=
  review_iff check_0ff3dfd51d73_19 e
example : tests check_0ff3dfd51d73_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第二十一条（节选）　公安机关根据水域治安管理的需要，向海事管理机构、渔政渔港监督管理机构查询船舶、船员和船舶进出港等信息时，海事管理机构、渔政渔港监督管理机构应当及时、准确提供其依照职责所采集的信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ff3dfd51d73_21 : Rule :=
  ⟨"公安机关根据水域治安管理的需要，向海事管理机构、渔政渔港监督管理机构查询船舶、船员和船舶进出港等信息时", "海事管理机构、渔政渔港监督管理机构", "", "及时、准确提供其依照职责所采集的信息", .duty⟩
theorem rule_0ff3dfd51d73_21 (e : Evidence) :
    review check_0ff3dfd51d73_21 e = outcome check_0ff3dfd51d73_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff3dfd51d73_21.context = .yes ∧ e.party check_0ff3dfd51d73_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff3dfd51d73_21.action = .yes ∧ qualification check_0ff3dfd51d73_21 e = .yes :=
  review_iff check_0ff3dfd51d73_21 e
example : tests check_0ff3dfd51d73_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第二十二条（节选）　本省船籍港船舶的船长、所有人或者经营者，应当及时向船籍港所在地公安机关报告注册或者登记船员以外的从业人员信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ff3dfd51d73_22 : Rule :=
  ⟨"本省船籍港船舶的船长、所有人或者经营者，", "本分句依上下文确定的适用主体", "及时", "向船籍港所在地公安机关报告注册或者登记船员以外的从业人员信息", .duty⟩
theorem rule_0ff3dfd51d73_22 (e : Evidence) :
    review check_0ff3dfd51d73_22 e = outcome check_0ff3dfd51d73_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff3dfd51d73_22.context = .yes ∧ e.party check_0ff3dfd51d73_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff3dfd51d73_22.action = .yes ∧ qualification check_0ff3dfd51d73_22 e = .yes :=
  review_iff check_0ff3dfd51d73_22 e
example : tests check_0ff3dfd51d73_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第二十三条（节选）　公安机关发现无船名号、无船舶证书和无船籍港的船舶，以及未经注册、登记的船舶从业人员，应当对船舶、船舶所有人或者经营者以及船舶从业人员进行信息采集，并告知相关行政机关依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ff3dfd51d73_23 : Rule :=
  ⟨"公安机关发现无船名号、无船舶证书和无船籍港的船舶，以及未经注册、登记的船舶从业人员，", "本分句依上下文确定的适用主体", "", "对船舶、船舶所有人或者经营者以及船舶从业人员进行信息采集，并告知相关行政机关依法处理", .duty⟩
theorem rule_0ff3dfd51d73_23 (e : Evidence) :
    review check_0ff3dfd51d73_23 e = outcome check_0ff3dfd51d73_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff3dfd51d73_23.context = .yes ∧ e.party check_0ff3dfd51d73_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff3dfd51d73_23.action = .yes ∧ qualification check_0ff3dfd51d73_23 e = .yes :=
  review_iff check_0ff3dfd51d73_23 e
example : tests check_0ff3dfd51d73_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第二十五条（节选）　船舶上发生治安案件和治安灾害事故时，有关船舶从业人员应当立即向公安机关报告，并协助公安机关进行调查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ff3dfd51d73_25 : Rule :=
  ⟨"船舶上发生治安案件和治安灾害事故时", "有关船舶从业人员", "立即", "向公安机关报告，并协助公安机关进行调查", .duty⟩
theorem rule_0ff3dfd51d73_25 (e : Evidence) :
    review check_0ff3dfd51d73_25 e = outcome check_0ff3dfd51d73_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff3dfd51d73_25.context = .yes ∧ e.party check_0ff3dfd51d73_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff3dfd51d73_25.action = .yes ∧ qualification check_0ff3dfd51d73_25 e = .yes :=
  review_iff check_0ff3dfd51d73_25 e
example : tests check_0ff3dfd51d73_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第三十一条（节选）　从事打捞业的单位或者个人，应当依法从事打捞作业并建立打捞物品登记制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ff3dfd51d73_31 : Rule :=
  ⟨"从事打捞业的单位或者个人，", "本分句依上下文确定的适用主体", "依法", "从事打捞作业并建立打捞物品登记制度", .duty⟩
theorem rule_0ff3dfd51d73_31 (e : Evidence) :
    review check_0ff3dfd51d73_31 e = outcome check_0ff3dfd51d73_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff3dfd51d73_31.context = .yes ∧ e.party check_0ff3dfd51d73_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff3dfd51d73_31.action = .yes ∧ qualification check_0ff3dfd51d73_31 e = .yes :=
  review_iff check_0ff3dfd51d73_31 e
example : tests check_0ff3dfd51d73_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第三十二条（节选）　在水域发现尸体的，由公安机关进行勘验鉴定，其他单位和个人不得擅自处理。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ff3dfd51d73_32 : Rule :=
  ⟨"在水域发现尸体的，由公安机关进行勘验鉴定", "其他单位和个人", "", "擅自处理", .ban⟩
theorem rule_0ff3dfd51d73_32 (e : Evidence) :
    review check_0ff3dfd51d73_32 e = outcome check_0ff3dfd51d73_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff3dfd51d73_32.context = .yes ∧ e.party check_0ff3dfd51d73_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff3dfd51d73_32.action = .yes ∧ qualification check_0ff3dfd51d73_32 e = .yes :=
  review_iff check_0ff3dfd51d73_32 e
example : tests check_0ff3dfd51d73_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第十四条（节选）　在入库河道、出库口门、溢洪河道内，不得设置影响行水的建筑物、构筑物、障碍物或者种植阻碍行洪的林木、高秆作物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d62f180aa3a4_14 : Rule :=
  ⟨"在入库河道、出库口门、溢洪河道内，", "本分句依上下文确定的适用主体", "", "设置影响行水的建筑物、构筑物、障碍物或者种植阻碍行洪的林木、高秆作物", .ban⟩
theorem rule_d62f180aa3a4_14 (e : Evidence) :
    review check_d62f180aa3a4_14 e = outcome check_d62f180aa3a4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d62f180aa3a4_14.context = .yes ∧ e.party check_d62f180aa3a4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d62f180aa3a4_14.action = .yes ∧ qualification check_d62f180aa3a4_14 e = .yes :=
  review_iff check_d62f180aa3a4_14 e
example : tests check_d62f180aa3a4_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第三十二条（节选）　向城镇污水集中处理设施排放水污染物应当达到国家、省有关标准和污水集中处理设施的接纳要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68c7c935e7ba_32 : Rule :=
  ⟨"向城镇污水集中处理设施排放水污染物", "本分句依上下文确定的适用主体", "", "达到国家、省有关标准和污水集中处理设施的接纳要求", .duty⟩
theorem rule_68c7c935e7ba_32 (e : Evidence) :
    review check_68c7c935e7ba_32 e = outcome check_68c7c935e7ba_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_68c7c935e7ba_32.context = .yes ∧ e.party check_68c7c935e7ba_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68c7c935e7ba_32.action = .yes ∧ qualification check_68c7c935e7ba_32 e = .yes :=
  review_iff check_68c7c935e7ba_32 e
example : tests check_68c7c935e7ba_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第六十五条（节选）　加油站、采油厂等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68c7c935e7ba_65 : Rule :=
  ⟨"加油站、采油厂等的地下油罐", "本分句依上下文确定的适用主体", "", "使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染", .duty⟩
theorem rule_68c7c935e7ba_65 (e : Evidence) :
    review check_68c7c935e7ba_65 e = outcome check_68c7c935e7ba_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_68c7c935e7ba_65.context = .yes ∧ e.party check_68c7c935e7ba_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68c7c935e7ba_65.action = .yes ∧ qualification check_68c7c935e7ba_65 e = .yes :=
  review_iff check_68c7c935e7ba_65 e
example : tests check_68c7c935e7ba_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第三十三条（节选）　因工程建设等确需进行的，应当经所在地交通运输主管部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cea0c0e1bcaa_33 : Rule :=
  ⟨"因工程建设等确需进行的，", "本分句依上下文确定的适用主体", "", "经所在地交通运输主管部门批准", .duty⟩
theorem rule_cea0c0e1bcaa_33 (e : Evidence) :
    review check_cea0c0e1bcaa_33 e = outcome check_cea0c0e1bcaa_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_cea0c0e1bcaa_33.context = .yes ∧ e.party check_cea0c0e1bcaa_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cea0c0e1bcaa_33.action = .yes ∧ qualification check_cea0c0e1bcaa_33 e = .yes :=
  review_iff check_cea0c0e1bcaa_33 e
example : tests check_cea0c0e1bcaa_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第七十四条（节选）　对餐饮趸船、住家船、农用自备船等船舶，县（市、区）人民政府应当组织交通运输、水利、应急管理、生态环境、城市管理、公安等部门和所在地乡镇人民政府、街道办事处加强监督检查，落实安全生产、污染防治等管理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cea0c0e1bcaa_74 : Rule :=
  ⟨"对餐饮趸船、住家船、农用自备船等船舶", "县（市、区）人民政府", "", "组织交通运输、水利、应急管理、生态环境、城市管理、公安等部门和所在地乡镇人民政府、街道办事处加强监督检查，落实安全生产、污染防治等管理措施", .duty⟩
theorem rule_cea0c0e1bcaa_74 (e : Evidence) :
    review check_cea0c0e1bcaa_74 e = outcome check_cea0c0e1bcaa_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_cea0c0e1bcaa_74.context = .yes ∧ e.party check_cea0c0e1bcaa_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cea0c0e1bcaa_74.action = .yes ∧ qualification check_cea0c0e1bcaa_74 e = .yes :=
  review_iff check_cea0c0e1bcaa_74 e
example : tests check_cea0c0e1bcaa_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第十二条（节选）　海域使用管理法第十八条第一款规定的项目用海，应当报国务院审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a1e892b9c1c_12 : Rule :=
  ⟨"海域使用管理法第十八条第一款规定的项目用海，", "本分句依上下文确定的适用主体", "", "报国务院审批", .duty⟩
theorem rule_4a1e892b9c1c_12 (e : Evidence) :
    review check_4a1e892b9c1c_12 e = outcome check_4a1e892b9c1c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a1e892b9c1c_12.context = .yes ∧ e.party check_4a1e892b9c1c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a1e892b9c1c_12.action = .yes ∧ qualification check_4a1e892b9c1c_12 e = .yes :=
  review_iff check_4a1e892b9c1c_12 e
example : tests check_4a1e892b9c1c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第十九条（节选）　建设工程消防设计文件技术审查、竣工验收消防查验、消防验收现场评定等消防审验技术服务机构及其从业人员，应当依法开展消防审验技术服务活动，接受住房和城乡建设主管部门的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01a9c73ee46d_19 : Rule :=
  ⟨"建设工程消防设计文件技术审查、竣工验收消防查验、消防验收现场评定等消防审验技术服务机构及其从业人员，", "本分句依上下文确定的适用主体", "依法", "开展消防审验技术服务活动，接受住房和城乡建设主管部门的监督管理", .duty⟩
theorem rule_01a9c73ee46d_19 (e : Evidence) :
    review check_01a9c73ee46d_19 e = outcome check_01a9c73ee46d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_19.context = .yes ∧ e.party check_01a9c73ee46d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_19.action = .yes ∧ qualification check_01a9c73ee46d_19 e = .yes :=
  review_iff check_01a9c73ee46d_19 e
example : tests check_01a9c73ee46d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三十三条（节选）　建设工程的建设、设计、施工、工程监理等单位及其从业人员，应当严格执行消防法律、法规、规章等规定和国家工程建设消防技术标准，依法对建设工程消防安全质量负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01a9c73ee46d_33 : Rule :=
  ⟨"建设工程的建设、设计、施工、工程监理等单位及其从业人员，", "本分句依上下文确定的适用主体", "", "严格执行消防法律、法规、规章等规定和国家工程建设消防技术标准，依法对建设工程消防安全质量负责", .duty⟩
theorem rule_01a9c73ee46d_33 (e : Evidence) :
    review check_01a9c73ee46d_33 e = outcome check_01a9c73ee46d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_33.context = .yes ∧ e.party check_01a9c73ee46d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_33.action = .yes ∧ qualification check_01a9c73ee46d_33 e = .yes :=
  review_iff check_01a9c73ee46d_33 e
example : tests check_01a9c73ee46d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三十六条（节选）　特殊建设工程消防设计审查应当依据法律、法规、规章和法律、行政法规强制要求的工程建设消防技术标准开展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01a9c73ee46d_36 : Rule :=
  ⟨"特殊建设工程消防设计审查", "本分句依上下文确定的适用主体", "", "依据法律、法规、规章和法律、行政法规强制要求的工程建设消防技术标准开展", .duty⟩
theorem rule_01a9c73ee46d_36 (e : Evidence) :
    review check_01a9c73ee46d_36 e = outcome check_01a9c73ee46d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_36.context = .yes ∧ e.party check_01a9c73ee46d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_36.action = .yes ∧ qualification check_01a9c73ee46d_36 e = .yes :=
  review_iff check_01a9c73ee46d_36 e
example : tests check_01a9c73ee46d_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十一条（节选）　住宅区以及其他由两个以上单位管理或者使用的建筑物的消防车通道、消防车登高操作场地应当设置标志，加强日常管理，保持畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01a9c73ee46d_41 : Rule :=
  ⟨"住宅区以及其他由两个以上单位管理或者使用的建筑物的消防车通道、消防车登高操作场地", "本分句依上下文确定的适用主体", "", "设置标志，加强日常管理，保持畅通", .duty⟩
theorem rule_01a9c73ee46d_41 (e : Evidence) :
    review check_01a9c73ee46d_41 e = outcome check_01a9c73ee46d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_41.context = .yes ∧ e.party check_01a9c73ee46d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_41.action = .yes ∧ qualification check_01a9c73ee46d_41 e = .yes :=
  review_iff check_01a9c73ee46d_41 e
example : tests check_01a9c73ee46d_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第七十二条（节选）　消防救援机构根据火灾调查的需要，可以封闭火灾现场。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01a9c73ee46d_72 : Rule :=
  ⟨"消防救援机构根据火灾调查的需要，", "本分句依上下文确定的适用主体", "", "封闭火灾现场", .choice⟩
theorem rule_01a9c73ee46d_72 (e : Evidence) :
    review check_01a9c73ee46d_72 e = outcome check_01a9c73ee46d_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a9c73ee46d_72.context = .yes ∧ e.party check_01a9c73ee46d_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a9c73ee46d_72.action = .yes ∧ qualification check_01a9c73ee46d_72 e = .yes :=
  review_iff check_01a9c73ee46d_72 e
example : tests check_01a9c73ee46d_72 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第二十五条（节选）　海洋捕捞的每网次渔获物中同品种的幼鱼重量不得超过其总重量的百分之二十；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9467bd115ba2_25 : Rule :=
  ⟨"海洋捕捞的每网次渔获物中同品种的幼鱼重量", "本分句依上下文确定的适用主体", "", "超过其总重量的百分之二十", .ban⟩
theorem rule_9467bd115ba2_25 (e : Evidence) :
    review check_9467bd115ba2_25 e = outcome check_9467bd115ba2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9467bd115ba2_25.context = .yes ∧ e.party check_9467bd115ba2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9467bd115ba2_25.action = .yes ∧ qualification check_9467bd115ba2_25 e = .yes :=
  review_iff check_9467bd115ba2_25 e
example : tests check_9467bd115ba2_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第三条（节选）　湿地保护应当加强原真性和完整性保护，坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能，增进湿地惠民，推进可持续发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76bd6ac33b75_3 : Rule :=
  ⟨"湿地保护", "湿地保护", "", "加强原真性和完整性保护，坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能，增进湿地惠民，推进可持续发展", .duty⟩
theorem rule_76bd6ac33b75_3 (e : Evidence) :
    review check_76bd6ac33b75_3 e = outcome check_76bd6ac33b75_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_76bd6ac33b75_3.context = .yes ∧ e.party check_76bd6ac33b75_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76bd6ac33b75_3.action = .yes ∧ qualification check_76bd6ac33b75_3 e = .yes :=
  review_iff check_76bd6ac33b75_3 e
example : tests check_76bd6ac33b75_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第十三条（节选）　爱卫会应当健全爱国卫生工作机制，组织全社会共同做好爱国卫生工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2229c3ad0e74_13 : Rule :=
  ⟨"爱卫会", "本分句依上下文确定的适用主体", "", "健全爱国卫生工作机制，组织全社会共同做好爱国卫生工作", .duty⟩
theorem rule_2229c3ad0e74_13 (e : Evidence) :
    review check_2229c3ad0e74_13 e = outcome check_2229c3ad0e74_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2229c3ad0e74_13.context = .yes ∧ e.party check_2229c3ad0e74_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2229c3ad0e74_13.action = .yes ∧ qualification check_2229c3ad0e74_13 e = .yes :=
  review_iff check_2229c3ad0e74_13 e
example : tests check_2229c3ad0e74_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第二十五条（节选）　报纸、电台、电视台等新闻媒体应当设置健康教育专栏，发布公益健康广告，开展健康知识宣传和教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2229c3ad0e74_25 : Rule :=
  ⟨"报纸、电台、电视台等新闻媒体", "本分句依上下文确定的适用主体", "", "设置健康教育专栏，发布公益健康广告，开展健康知识宣传和教育", .duty⟩
theorem rule_2229c3ad0e74_25 (e : Evidence) :
    review check_2229c3ad0e74_25 e = outcome check_2229c3ad0e74_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2229c3ad0e74_25.context = .yes ∧ e.party check_2229c3ad0e74_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2229c3ad0e74_25.action = .yes ∧ qualification check_2229c3ad0e74_25 e = .yes :=
  review_iff check_2229c3ad0e74_25 e
example : tests check_2229c3ad0e74_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第二十九条（节选）　国家机关、企业事业单位和其他组织应当对本单位职工进行健康教育、组织健康检查，减少和控制职业伤害、职业病以及其他相关疾病发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2229c3ad0e74_29 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织", "国家机关、企业事业单位和其他组织", "", "对本单位职工进行健康教育、组织健康检查，减少和控制职业伤害、职业病以及其他相关疾病发生", .duty⟩
theorem rule_2229c3ad0e74_29 (e : Evidence) :
    review check_2229c3ad0e74_29 e = outcome check_2229c3ad0e74_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2229c3ad0e74_29.context = .yes ∧ e.party check_2229c3ad0e74_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2229c3ad0e74_29.action = .yes ∧ qualification check_2229c3ad0e74_29 e = .yes :=
  review_iff check_2229c3ad0e74_29 e
example : tests check_2229c3ad0e74_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第四十二条（节选）　国家机关、企业事业单位和其他组织应当积极参加病媒生物预防控制活动，落实预防控制措施，达到国家规定的预防控制标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2229c3ad0e74_42 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织", "国家机关、企业事业单位和其他组织", "", "积极参加病媒生物预防控制活动，落实预防控制措施，达到国家规定的预防控制标准", .duty⟩
theorem rule_2229c3ad0e74_42 (e : Evidence) :
    review check_2229c3ad0e74_42 e = outcome check_2229c3ad0e74_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_2229c3ad0e74_42.context = .yes ∧ e.party check_2229c3ad0e74_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2229c3ad0e74_42.action = .yes ∧ qualification check_2229c3ad0e74_42 e = .yes :=
  review_iff check_2229c3ad0e74_42 e
example : tests check_2229c3ad0e74_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第四十四条（节选）　医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理场等易孳生病媒生物场所，应当建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2229c3ad0e74_44 : Rule :=
  ⟨"医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理场等易孳生病媒生物场所，", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作", .duty⟩
theorem rule_2229c3ad0e74_44 (e : Evidence) :
    review check_2229c3ad0e74_44 e = outcome check_2229c3ad0e74_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2229c3ad0e74_44.context = .yes ∧ e.party check_2229c3ad0e74_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2229c3ad0e74_44.action = .yes ∧ qualification check_2229c3ad0e74_44 e = .yes :=
  review_iff check_2229c3ad0e74_44 e
example : tests check_2229c3ad0e74_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第三十条（节选）　街道办事处（乡镇人民政府）应当建立由社区居（村）民委员会、公安派出所、业主委员会、物业服务企业等参加的联席会议制度，协调处理物业管理重大事宜。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ba1afce5484_30 : Rule :=
  ⟨"街道办事处（乡镇人民政府）", "本分句依上下文确定的适用主体", "", "建立由社区居（村）民委员会、公安派出所、业主委员会、物业服务企业等参加的联席会议制度，协调处理物业管理重大事宜", .duty⟩
theorem rule_4ba1afce5484_30 (e : Evidence) :
    review check_4ba1afce5484_30 e = outcome check_4ba1afce5484_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba1afce5484_30.context = .yes ∧ e.party check_4ba1afce5484_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba1afce5484_30.action = .yes ∧ qualification check_4ba1afce5484_30 e = .yes :=
  review_iff check_4ba1afce5484_30 e
example : tests check_4ba1afce5484_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第六十九条（节选）　城市管理、公安、市场监督管理、生态环境、卫生健康、自然资源等行政管理部门和消防管理机构，应当加强物业管理区域内公共秩序、治安消防、环境卫生、房屋使用等方面的监督管理，建立违法行为投诉登记制度，并在物业管理区域内显著位置公布联系人姓名和联系方式，依法处理物业管理区域内的违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ba1afce5484_69 : Rule :=
  ⟨"城市管理、公安、市场监督管理、生态环境、卫生健康、自然资源等行政管理部门和消防管理机构，", "本分句依上下文确定的适用主体", "", "加强物业管理区域内公共秩序、治安消防、环境卫生、房屋使用等方面的监督管理，建立违法行为投诉登记制度，并在物业管理区域内显著位置公布联系人姓名和联系方式，依法处理物业管理区域内的违法行为", .duty⟩
theorem rule_4ba1afce5484_69 (e : Evidence) :
    review check_4ba1afce5484_69 e = outcome check_4ba1afce5484_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba1afce5484_69.context = .yes ∧ e.party check_4ba1afce5484_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba1afce5484_69.action = .yes ∧ qualification check_4ba1afce5484_69 e = .yes :=
  review_iff check_4ba1afce5484_69 e
example : tests check_4ba1afce5484_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第七十六条（节选）　本条例施行后受让土地的住宅物业配置电梯的，建设单位应当在交付使用前按照建筑安装总费用百分之一的比例交存资金，专项用于电梯、消防等设施设备的更新和改造。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ba1afce5484_76 : Rule :=
  ⟨"本条例施行后受让土地的住宅物业配置电梯的", "建设单位", "", "在交付使用前按照建筑安装总费用百分之一的比例交存资金，专项用于电梯、消防等设施设备的更新和改造", .duty⟩
theorem rule_4ba1afce5484_76 (e : Evidence) :
    review check_4ba1afce5484_76 e = outcome check_4ba1afce5484_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba1afce5484_76.context = .yes ∧ e.party check_4ba1afce5484_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba1afce5484_76.action = .yes ∧ qualification check_4ba1afce5484_76 e = .yes :=
  review_iff check_4ba1afce5484_76 e
example : tests check_4ba1afce5484_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二十八条（节选）　急诊抢救病人需要用血时，医疗机构应当先给予用血，然后用血者按照有关规定补办用血手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d40a7474914_28 : Rule :=
  ⟨"急诊抢救病人需要用血时", "医疗机构", "", "先给予用血，然后用血者按照有关规定补办用血手续", .duty⟩
theorem rule_1d40a7474914_28 (e : Evidence) :
    review check_1d40a7474914_28 e = outcome check_1d40a7474914_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d40a7474914_28.context = .yes ∧ e.party check_1d40a7474914_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d40a7474914_28.action = .yes ∧ qualification check_1d40a7474914_28 e = .yes :=
  review_iff check_1d40a7474914_28 e
example : tests check_1d40a7474914_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第二十五条（节选）　卫生健康（疾病预防控制）部门对现制现售饮用水经营者开展卫生监督，应当检查设备的卫生许可批准文件、原水、周围环境、水处理材料更换以及信息公示情况，并按照规定抽检出水水质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ee561c83228_25 : Rule :=
  ⟨"卫生健康（疾病预防控制）部门对现制现售饮用水经营者开展卫生监督，", "本分句依上下文确定的适用主体", "", "检查设备的卫生许可批准文件、原水、周围环境、水处理材料更换以及信息公示情况，并按照规定抽检出水水质", .duty⟩
theorem rule_9ee561c83228_25 (e : Evidence) :
    review check_9ee561c83228_25 e = outcome check_9ee561c83228_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ee561c83228_25.context = .yes ∧ e.party check_9ee561c83228_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ee561c83228_25.action = .yes ∧ qualification check_9ee561c83228_25 e = .yes :=
  review_iff check_9ee561c83228_25 e
example : tests check_9ee561c83228_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第二十六条（节选）　卫生健康（疾病预防控制）部门对涉水产品生产企业开展卫生监督，应当检查涉水产品生产过程、原材料使用等情况，查阅涉水产品的卫生许可批准文件及其标签和说明书等资料，并按照规定抽检产品卫生质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ee561c83228_26 : Rule :=
  ⟨"卫生健康（疾病预防控制）部门对涉水产品生产企业开展卫生监督，", "本分句依上下文确定的适用主体", "", "检查涉水产品生产过程、原材料使用等情况，查阅涉水产品的卫生许可批准文件及其标签和说明书等资料，并按照规定抽检产品卫生质量", .duty⟩
theorem rule_9ee561c83228_26 (e : Evidence) :
    review check_9ee561c83228_26 e = outcome check_9ee561c83228_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ee561c83228_26.context = .yes ∧ e.party check_9ee561c83228_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ee561c83228_26.action = .yes ∧ qualification check_9ee561c83228_26 e = .yes :=
  review_iff check_9ee561c83228_26 e
example : tests check_9ee561c83228_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第二十九条（节选）　卫生健康（疾病预防控制）部门发现生活饮用水水质异常，应当及时开展调查，采集水样进行检验和评估；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ee561c83228_29 : Rule :=
  ⟨"卫生健康（疾病预防控制）部门发现生活饮用水水质异常，", "本分句依上下文确定的适用主体", "及时", "开展调查，采集水样进行检验和评估", .duty⟩
theorem rule_9ee561c83228_29 (e : Evidence) :
    review check_9ee561c83228_29 e = outcome check_9ee561c83228_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ee561c83228_29.context = .yes ∧ e.party check_9ee561c83228_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ee561c83228_29.action = .yes ∧ qualification check_9ee561c83228_29 e = .yes :=
  review_iff check_9ee561c83228_29 e
example : tests check_9ee561c83228_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第三条（节选）　生物多样性保护应当遵循尊重自然、保护优先、政府主导、社会参与、风险预防、可持续利用原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_022ee3b00685_3 : Rule :=
  ⟨"生物多样性保护", "生物多样性保护", "", "遵循尊重自然、保护优先、政府主导、社会参与、风险预防、可持续利用原则", .duty⟩
theorem rule_022ee3b00685_3 (e : Evidence) :
    review check_022ee3b00685_3 e = outcome check_022ee3b00685_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_022ee3b00685_3.context = .yes ∧ e.party check_022ee3b00685_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_022ee3b00685_3.action = .yes ∧ qualification check_022ee3b00685_3 e = .yes :=
  review_iff check_022ee3b00685_3 e
example : tests check_022ee3b00685_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
