import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第十九条（节选）　农村畜禽养殖实行人畜分离，畜禽粪便和养殖废弃物应当按照乡村清洁要求进行收集处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_15fd050bfd24_19 : Rule :=
  ⟨"农村畜禽养殖实行人畜分离，畜禽粪便和养殖废弃物", "本分句依上下文确定的适用主体", "", "按照乡村清洁要求进行收集处理", .duty⟩
theorem rule_15fd050bfd24_19 (e : Evidence) :
    review check_15fd050bfd24_19 e = outcome check_15fd050bfd24_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_15fd050bfd24_19.context = .yes ∧ e.party check_15fd050bfd24_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15fd050bfd24_19.action = .yes ∧ qualification check_15fd050bfd24_19 e = .yes :=
  review_iff check_15fd050bfd24_19 e
example : tests check_15fd050bfd24_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第九条（节选）　乡村绿化规划应当符合乡村经济社会发展的需要，体现热带、亚热带的地域特点和当地民族传统特色，保护耕地、生物多样性、历史文化和自然遗产等，突出乡村风貌提升，加快推进人与自然和谐共生的现代化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86d9aa2f4eb2_9 : Rule :=
  ⟨"乡村绿化规划", "乡村绿化规划", "", "符合乡村经济社会发展的需要，体现热带、亚热带的地域特点和当地民族传统特色，保护耕地、生物多样性、历史文化和自然遗产等，突出乡村风貌提升，加快推进人与自然和谐共生的现代化", .duty⟩
theorem rule_86d9aa2f4eb2_9 (e : Evidence) :
    review check_86d9aa2f4eb2_9 e = outcome check_86d9aa2f4eb2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_86d9aa2f4eb2_9.context = .yes ∧ e.party check_86d9aa2f4eb2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86d9aa2f4eb2_9.action = .yes ∧ qualification check_86d9aa2f4eb2_9 e = .yes :=
  review_iff check_86d9aa2f4eb2_9 e
example : tests check_86d9aa2f4eb2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第四条（节选）　自治州、县（市）人民政府应当将养犬管理工作纳入社会治理工作体系，建立养犬管理协调工作机制，养犬管理工作所需经费列入同级财政预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0f84fdbd3e2_4 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将养犬管理工作纳入社会治理工作体系，建立养犬管理协调工作机制，养犬管理工作所需经费列入同级财政预算", .duty⟩
theorem rule_a0f84fdbd3e2_4 (e : Evidence) :
    review check_a0f84fdbd3e2_4 e = outcome check_a0f84fdbd3e2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f84fdbd3e2_4.context = .yes ∧ e.party check_a0f84fdbd3e2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f84fdbd3e2_4.action = .yes ∧ qualification check_a0f84fdbd3e2_4 e = .yes :=
  review_iff check_a0f84fdbd3e2_4 e
example : tests check_a0f84fdbd3e2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第十条（节选）　养犬人应当自本条例施行之日起30日内办理养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0f84fdbd3e2_10 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "自本条例施行之日起30日内办理养犬登记", .duty⟩
theorem rule_a0f84fdbd3e2_10 (e : Evidence) :
    review check_a0f84fdbd3e2_10 e = outcome check_a0f84fdbd3e2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f84fdbd3e2_10.context = .yes ∧ e.party check_a0f84fdbd3e2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f84fdbd3e2_10.action = .yes ∧ qualification check_a0f84fdbd3e2_10 e = .yes :=
  review_iff check_a0f84fdbd3e2_10 e
example : tests check_a0f84fdbd3e2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第十三条（节选）　综合行政执法部门可以通过购买服务或者其他方式建立犬只留检收容场所，负责接收弃养、流浪犬只以及执法机关在查办案件中依法扣押和没收的犬只。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0f84fdbd3e2_13 : Rule :=
  ⟨"综合行政执法部门", "综合行政执法部门", "", "通过购买服务或者其他方式建立犬只留检收容场所，负责接收弃养、流浪犬只以及执法机关在查办案件中依法扣押和没收的犬只", .choice⟩
theorem rule_a0f84fdbd3e2_13 (e : Evidence) :
    review check_a0f84fdbd3e2_13 e = outcome check_a0f84fdbd3e2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f84fdbd3e2_13.context = .yes ∧ e.party check_a0f84fdbd3e2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f84fdbd3e2_13.action = .yes ∧ qualification check_a0f84fdbd3e2_13 e = .yes :=
  review_iff check_a0f84fdbd3e2_13 e
example : tests check_a0f84fdbd3e2_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二十八条（节选）　履行统一领导职责或者处置突发事件的人民政府宣布解除应急响应或者完成组织安排的工作任务后，应急网格员应当及时退出。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_689f1197be44_28 : Rule :=
  ⟨"履行统一领导职责或者处置突发事件的人民政府宣布解除应急响应或者完成组织安排的工作任务后，应急网格员", "本分句依上下文确定的适用主体", "", "及时退出", .duty⟩
theorem rule_689f1197be44_28 (e : Evidence) :
    review check_689f1197be44_28 e = outcome check_689f1197be44_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_689f1197be44_28.context = .yes ∧ e.party check_689f1197be44_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_689f1197be44_28.action = .yes ∧ qualification check_689f1197be44_28 e = .yes :=
  review_iff check_689f1197be44_28 e
example : tests check_689f1197be44_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十二条（节选）　自治州、县（市）人民政府应当对濒临消失、传承困难的非物质文化遗产代表性项目及代表性传承人，通过真实、完整记录非物质文化遗产代表性传承人掌握的技艺流程，征集和保存相关资料、实物，保护相关场所等方式，实行抢救性保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e943acc02a0_12 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "对濒临消失、传承困难的非物质文化遗产代表性项目及代表性传承人，通过真实、完整记录非物质文化遗产代表性传承人掌握的技艺流程，征集和保存相关资料、实物，保护相关场所等方式，实行抢救性保护", .duty⟩
theorem rule_1e943acc02a0_12 (e : Evidence) :
    review check_1e943acc02a0_12 e = outcome check_1e943acc02a0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e943acc02a0_12.context = .yes ∧ e.party check_1e943acc02a0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e943acc02a0_12.action = .yes ∧ qualification check_1e943acc02a0_12 e = .yes :=
  review_iff check_1e943acc02a0_12 e
example : tests check_1e943acc02a0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十三条（节选）　自治州、县（市）人民政府应当对存续状态好、有一定消费群体、具有市场潜力和发展优势的传统技艺、传统美术和传统医药类非物质文化遗产代表性项目，保持传统工艺流程整体性和核心技艺真实性，通过完善和创新产品或服务、培育和开发市场等方式，实行生产性保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e943acc02a0_13 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "对存续状态好、有一定消费群体、具有市场潜力和发展优势的传统技艺、传统美术和传统医药类非物质文化遗产代表性项目，保持传统工艺流程整体性和核心技艺真实性，通过完善和创新产品或服务、培育和开发市场等方式，实行生产性保护", .duty⟩
theorem rule_1e943acc02a0_13 (e : Evidence) :
    review check_1e943acc02a0_13 e = outcome check_1e943acc02a0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e943acc02a0_13.context = .yes ∧ e.party check_1e943acc02a0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e943acc02a0_13.action = .yes ∧ qualification check_1e943acc02a0_13 e = .yes :=
  review_iff check_1e943acc02a0_13 e
example : tests check_1e943acc02a0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
