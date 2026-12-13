import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第五十六条（节选）　物业服务企业、业主委员会或者物业管理委员会应当及时劝阻、制止；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d7f796a17a9e_56 : Rule :=
  ⟨"物业服务企业、业主委员会或者物业管理委员会", "物业服务企业、业主委员会或者物业管理委员会", "及时", "劝阻、制止", .duty⟩
theorem rule_d7f796a17a9e_56 (e : Evidence) :
    review check_d7f796a17a9e_56 e = outcome check_d7f796a17a9e_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7f796a17a9e_56.context = .yes ∧ e.party check_d7f796a17a9e_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7f796a17a9e_56.action = .yes ∧ qualification check_d7f796a17a9e_56 e = .yes :=
  review_iff check_d7f796a17a9e_56 e
example : tests check_d7f796a17a9e_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据经济社会发展需要，参照省相关规定，可以与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a006f5967c82_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据经济社会发展需要，参照省相关规定，", "本分句依上下文确定的适用主体", "", "与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_a006f5967c82_6 (e : Evidence) :
    review check_a006f5967c82_6 e = outcome check_a006f5967c82_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a006f5967c82_6.context = .yes ∧ e.party check_a006f5967c82_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a006f5967c82_6.action = .yes ∧ qualification check_a006f5967c82_6 e = .yes :=
  review_iff check_a006f5967c82_6 e
example : tests check_a006f5967c82_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第二十条（节选）　三级山体保护名录的山体保护控制线内，不得违反山体保护总体规划和山体保护规划的要求开展相关活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f497d4000a5c_20 : Rule :=
  ⟨"三级山体保护名录的山体保护控制线内，", "本分句依上下文确定的适用主体", "", "违反山体保护总体规划和山体保护规划的要求开展相关活动", .ban⟩
theorem rule_f497d4000a5c_20 (e : Evidence) :
    review check_f497d4000a5c_20 e = outcome check_f497d4000a5c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f497d4000a5c_20.context = .yes ∧ e.party check_f497d4000a5c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f497d4000a5c_20.action = .yes ∧ qualification check_f497d4000a5c_20 e = .yes :=
  review_iff check_f497d4000a5c_20 e
example : tests check_f497d4000a5c_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第二十条（节选）　特殊困难家庭的房屋安全鉴定、危险房屋治理，可以向房屋所在地的县级市（区）人民政府申请房屋安全救助，具体办法由市人民政府另行制定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c5fafa6f8ab2_20 : Rule :=
  ⟨"特殊困难家庭的房屋安全鉴定、危险房屋治理，", "本分句依上下文确定的适用主体", "", "向房屋所在地的县级市（区）人民政府申请房屋安全救助，具体办法由市人民政府另行制定", .choice⟩
theorem rule_c5fafa6f8ab2_20 (e : Evidence) :
    review check_c5fafa6f8ab2_20 e = outcome check_c5fafa6f8ab2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5fafa6f8ab2_20.context = .yes ∧ e.party check_c5fafa6f8ab2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5fafa6f8ab2_20.action = .yes ∧ qualification check_c5fafa6f8ab2_20 e = .yes :=
  review_iff check_c5fafa6f8ab2_20 e
example : tests check_c5fafa6f8ab2_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第三十二条（节选）　住房和城乡建设部门应当依法对鉴定活动实施监督管理，通过抽查、专项检查等方式，对房屋安全鉴定单位、建筑幕墙检验检测单位出具的房屋安全鉴定报告或者可靠性检验评估报告质量等进行监督检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c5fafa6f8ab2_32 : Rule :=
  ⟨"住房和城乡建设部门", "住房和城乡建设部门", "依法", "对鉴定活动实施监督管理，通过抽查、专项检查等方式，对房屋安全鉴定单位、建筑幕墙检验检测单位出具的房屋安全鉴定报告或者可靠性检验评估报告质量等进行监督检查", .duty⟩
theorem rule_c5fafa6f8ab2_32 (e : Evidence) :
    review check_c5fafa6f8ab2_32 e = outcome check_c5fafa6f8ab2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5fafa6f8ab2_32.context = .yes ∧ e.party check_c5fafa6f8ab2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5fafa6f8ab2_32.action = .yes ∧ qualification check_c5fafa6f8ab2_32 e = .yes :=
  review_iff check_c5fafa6f8ab2_32 e
example : tests check_c5fafa6f8ab2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第十六条（节选）　建设工程的消防设计、施工应当符合消防技术标准，施工现场的消防安全由施工单位负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f98bc38da1f_16 : Rule :=
  ⟨"建设工程的消防设计、施工", "本分句依上下文确定的适用主体", "", "符合消防技术标准，施工现场的消防安全由施工单位负责", .duty⟩
theorem rule_5f98bc38da1f_16 (e : Evidence) :
    review check_5f98bc38da1f_16 e = outcome check_5f98bc38da1f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f98bc38da1f_16.context = .yes ∧ e.party check_5f98bc38da1f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f98bc38da1f_16.action = .yes ∧ qualification check_5f98bc38da1f_16 e = .yes :=
  review_iff check_5f98bc38da1f_16 e
example : tests check_5f98bc38da1f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第二十二条（节选）　生产、储存、经营其他可燃物品的场所确需与居住场所设置在同一建筑物内的，应当按照消防技术标准，采取防火分隔措施，设置报警、疏散、逃生等设施，加强用火用电管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f98bc38da1f_22 : Rule :=
  ⟨"生产、储存、经营其他可燃物品的场所确需与居住场所设置在同一建筑物内的，", "本分句依上下文确定的适用主体", "", "按照消防技术标准，采取防火分隔措施，设置报警、疏散、逃生等设施，加强用火用电管理", .duty⟩
theorem rule_5f98bc38da1f_22 (e : Evidence) :
    review check_5f98bc38da1f_22 e = outcome check_5f98bc38da1f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f98bc38da1f_22.context = .yes ∧ e.party check_5f98bc38da1f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f98bc38da1f_22.action = .yes ∧ qualification check_5f98bc38da1f_22 e = .yes :=
  review_iff check_5f98bc38da1f_22 e
example : tests check_5f98bc38da1f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第二十二条（节选）　食品药品监督管理部门应当按照镇江香醋国家标准对全部镇江香醋生产经营者每年至少开展一次监督抽检并公布结果；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f257aa95d353_22 : Rule :=
  ⟨"食品药品监督管理部门", "食品药品监督管理部门", "", "按照镇江香醋国家标准对全部镇江香醋生产经营者每年至少开展一次监督抽检并公布结果", .duty⟩
theorem rule_f257aa95d353_22 (e : Evidence) :
    review check_f257aa95d353_22 e = outcome check_f257aa95d353_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f257aa95d353_22.context = .yes ∧ e.party check_f257aa95d353_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f257aa95d353_22.action = .yes ∧ qualification check_f257aa95d353_22 e = .yes :=
  review_iff check_f257aa95d353_22 e
example : tests check_f257aa95d353_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
