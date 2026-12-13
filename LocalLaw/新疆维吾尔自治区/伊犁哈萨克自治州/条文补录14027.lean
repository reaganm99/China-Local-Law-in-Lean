import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十一条（节选）　施工单位在施工过程中应当保护人文和自然景观，施工结束后应当将建筑废弃物运至指定地点进行填埋或者销毁，并恢复周围植被。
同句分段核对义务与义务
-/
def check_9fa4ed44f19b_31 : Rule :=
  ⟨⟨"施工单位在施工过程中", .duty, "保护人文和自然景观"⟩, ⟨"施工结束后", .duty, "将建筑废弃物运至指定地点进行填埋或者销毁，并恢复周围植被"⟩⟩
theorem rule_9fa4ed44f19b_31 (a b : Evidence) :
    review check_9fa4ed44f19b_31 a b =
      (interpret check_9fa4ed44f19b_31.first.mode .yes, interpret check_9fa4ed44f19b_31.second.mode .yes) ↔
      (a.applies check_9fa4ed44f19b_31.first = .yes ∧ a.occurrence check_9fa4ed44f19b_31.first = .yes) ∧
      (b.applies check_9fa4ed44f19b_31.second = .yes ∧ b.occurrence check_9fa4ed44f19b_31.second = .yes) :=
  review_iff check_9fa4ed44f19b_31 a b
example : tests check_9fa4ed44f19b_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第八条（节选）　改建的民宿建筑，不得破坏建筑主体和承重结构，必要时应当采取加固措施并进行安全鉴定，确保建筑使用安全。
同句分段核对禁止与义务
-/
def check_524ed0691548_8 : Rule :=
  ⟨⟨"改建的民宿建筑，", .ban, "破坏建筑主体和承重结构"⟩, ⟨"必要时", .duty, "采取加固措施并进行安全鉴定，确保建筑使用安全"⟩⟩
theorem rule_524ed0691548_8 (a b : Evidence) :
    review check_524ed0691548_8 a b =
      (interpret check_524ed0691548_8.first.mode .yes, interpret check_524ed0691548_8.second.mode .yes) ↔
      (a.applies check_524ed0691548_8.first = .yes ∧ a.occurrence check_524ed0691548_8.first = .yes) ∧
      (b.applies check_524ed0691548_8.second = .yes ∧ b.occurrence check_524ed0691548_8.second = .yes) :=
  review_iff check_524ed0691548_8 a b
example : tests check_524ed0691548_8 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第十三条（节选）　民宿经营者提供的服务信息应当客观、真实，不得对其服务质量、订房数量、用户评价、曾获荣誉等作虚假的商业宣传。
同句分段核对义务与禁止
-/
def check_524ed0691548_13 : Rule :=
  ⟨⟨"民宿经营者提供的服务信息", .duty, "客观、真实"⟩, ⟨"", .ban, "对其服务质量、订房数量、用户评价、曾获荣誉等作虚假的商业宣传"⟩⟩
theorem rule_524ed0691548_13 (a b : Evidence) :
    review check_524ed0691548_13 a b =
      (interpret check_524ed0691548_13.first.mode .yes, interpret check_524ed0691548_13.second.mode .yes) ↔
      (a.applies check_524ed0691548_13.first = .yes ∧ a.occurrence check_524ed0691548_13.first = .yes) ∧
      (b.applies check_524ed0691548_13.second = .yes ∧ b.occurrence check_524ed0691548_13.second = .yes) :=
  review_iff check_524ed0691548_13 a b
example : tests check_524ed0691548_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第十条（节选）　从天然渔业水域引水、调水的建设项目，建设单位应当在取水口建立网栅等保护设施，保护设施应当与建设项目同时设计、同时施工、同时使用。
同句分段核对义务与义务
-/
def check_44a28eeead2a_10 : Rule :=
  ⟨⟨"从天然渔业水域引水、调水的建设项目，建设单位", .duty, "在取水口建立网栅等保护设施"⟩, ⟨"保护设施", .duty, "与建设项目同时设计、同时施工、同时使用"⟩⟩
theorem rule_44a28eeead2a_10 (a b : Evidence) :
    review check_44a28eeead2a_10 a b =
      (interpret check_44a28eeead2a_10.first.mode .yes, interpret check_44a28eeead2a_10.second.mode .yes) ↔
      (a.applies check_44a28eeead2a_10.first = .yes ∧ a.occurrence check_44a28eeead2a_10.first = .yes) ∧
      (b.applies check_44a28eeead2a_10.second = .yes ∧ b.occurrence check_44a28eeead2a_10.second = .yes) :=
  review_iff check_44a28eeead2a_10 a b
example : tests check_44a28eeead2a_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第二十三条（节选）　任何单位和个人不得擅自砍伐树木，确需砍伐的应当依法经有管辖权的主管部门批准，并按照国家有关规定补植树木或者采取其他补救措施。
同句分段核对禁止与义务
-/
def check_8b92641bdabe_23 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "擅自砍伐树木"⟩, ⟨"确需砍伐的", .duty, "依法经有管辖权的主管部门批准，并按照国家有关规定补植树木或者采取其他补救措施"⟩⟩
theorem rule_8b92641bdabe_23 (a b : Evidence) :
    review check_8b92641bdabe_23 a b =
      (interpret check_8b92641bdabe_23.first.mode .yes, interpret check_8b92641bdabe_23.second.mode .yes) ↔
      (a.applies check_8b92641bdabe_23.first = .yes ∧ a.occurrence check_8b92641bdabe_23.first = .yes) ∧
      (b.applies check_8b92641bdabe_23.second = .yes ∧ b.occurrence check_8b92641bdabe_23.second = .yes) :=
  review_iff check_8b92641bdabe_23 a b
example : tests check_8b92641bdabe_23 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第二十七条（节选）　市政、交通、电力、通讯等建设工程项目应当避让树木、绿地；确实无法避让的，有关单位应当依法协商处理。
同句分段核对义务与义务
-/
def check_8b92641bdabe_27 : Rule :=
  ⟨⟨"市政、交通、电力、通讯等建设工程项目", .duty, "避让树木、绿地"⟩, ⟨"确实无法避让的，有关单位", .duty, "依法协商处理"⟩⟩
theorem rule_8b92641bdabe_27 (a b : Evidence) :
    review check_8b92641bdabe_27 a b =
      (interpret check_8b92641bdabe_27.first.mode .yes, interpret check_8b92641bdabe_27.second.mode .yes) ↔
      (a.applies check_8b92641bdabe_27.first = .yes ∧ a.occurrence check_8b92641bdabe_27.first = .yes) ∧
      (b.applies check_8b92641bdabe_27.second = .yes ∧ b.occurrence check_8b92641bdabe_27.second = .yes) :=
  review_iff check_8b92641bdabe_27 a b
example : tests check_8b92641bdabe_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第二十一条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）对水土流失严重有沙化趋势或者坡度大于25度已经开垦的草原，应当有计划地退耕还草；已造成退化、沙化、盐碱化、荒漠化的，应当限期治理。
同句分段核对义务与义务
-/
def check_b9019dab9155_21 : Rule :=
  ⟨⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）对水土流失严重有沙化趋势或者坡度大于25度已经开垦的草原，", .duty, "有计划地退耕还草"⟩, ⟨"已造成退化、沙化、盐碱化、荒漠化的，", .duty, "限期治理"⟩⟩
theorem rule_b9019dab9155_21 (a b : Evidence) :
    review check_b9019dab9155_21 a b =
      (interpret check_b9019dab9155_21.first.mode .yes, interpret check_b9019dab9155_21.second.mode .yes) ↔
      (a.applies check_b9019dab9155_21.first = .yes ∧ a.occurrence check_b9019dab9155_21.first = .yes) ∧
      (b.applies check_b9019dab9155_21.second = .yes ∧ b.occurrence check_b9019dab9155_21.second = .yes) :=
  review_iff check_b9019dab9155_21 a b
example : tests check_b9019dab9155_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第二十三条（节选）　公民、法人和其他组织应当按照生态环境保护的相关规定处理废气、废水、废渣和其他废弃物，不得污染森林、草原、湿地生态环境。
同句分段核对义务与禁止
-/
def check_b9019dab9155_23 : Rule :=
  ⟨⟨"公民、法人和其他组织", .duty, "按照生态环境保护的相关规定处理废气、废水、废渣和其他废弃物"⟩, ⟨"", .ban, "污染森林、草原、湿地生态环境"⟩⟩
theorem rule_b9019dab9155_23 (a b : Evidence) :
    review check_b9019dab9155_23 a b =
      (interpret check_b9019dab9155_23.first.mode .yes, interpret check_b9019dab9155_23.second.mode .yes) ↔
      (a.applies check_b9019dab9155_23.first = .yes ∧ a.occurrence check_b9019dab9155_23.first = .yes) ∧
      (b.applies check_b9019dab9155_23.second = .yes ∧ b.occurrence check_b9019dab9155_23.second = .yes) :=
  review_iff check_b9019dab9155_23 a b
example : tests check_b9019dab9155_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十八条（节选）　在伊犁河干流及其支流新建水能资源开发利用的项目，应当符合国家规定的防洪标准和其他有关技术要求，工程建设方案应当依法报经有关水主管部门审查同意。
同句分段核对义务与义务
-/
def check_b9019dab9155_48 : Rule :=
  ⟨⟨"在伊犁河干流及其支流新建水能资源开发利用的项目，", .duty, "符合国家规定的防洪标准和其他有关技术要求"⟩, ⟨"工程建设方案", .duty, "依法报经有关水主管部门审查同意"⟩⟩
theorem rule_b9019dab9155_48 (a b : Evidence) :
    review check_b9019dab9155_48 a b =
      (interpret check_b9019dab9155_48.first.mode .yes, interpret check_b9019dab9155_48.second.mode .yes) ↔
      (a.applies check_b9019dab9155_48.first = .yes ∧ a.occurrence check_b9019dab9155_48.first = .yes) ∧
      (b.applies check_b9019dab9155_48.second = .yes ∧ b.occurrence check_b9019dab9155_48.second = .yes) :=
  review_iff check_b9019dab9155_48 a b
example : tests check_b9019dab9155_48 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第五十三条（节选）　旅游景区（景点）应当优先选择电能、太阳能、风能等清洁能源；旅游观光车、船（艇）及其他服务设施应当符合环境保护标准。
同句分段核对义务与义务
-/
def check_b9019dab9155_53 : Rule :=
  ⟨⟨"旅游景区（景点）", .duty, "优先选择电能、太阳能、风能等清洁能源"⟩, ⟨"旅游观光车、船（艇）及其他服务设施", .duty, "符合环境保护标准"⟩⟩
theorem rule_b9019dab9155_53 (a b : Evidence) :
    review check_b9019dab9155_53 a b =
      (interpret check_b9019dab9155_53.first.mode .yes, interpret check_b9019dab9155_53.second.mode .yes) ↔
      (a.applies check_b9019dab9155_53.first = .yes ∧ a.occurrence check_b9019dab9155_53.first = .yes) ∧
      (b.applies check_b9019dab9155_53.second = .yes ∧ b.occurrence check_b9019dab9155_53.second = .yes) :=
  review_iff check_b9019dab9155_53 a b
example : tests check_b9019dab9155_53 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
