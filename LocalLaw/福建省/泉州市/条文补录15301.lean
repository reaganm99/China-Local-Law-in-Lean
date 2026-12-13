import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第十三条（节选）　遗产区和缓冲区内的建设工程，以及景观控制区内可能影响遗产突出普遍价值及其真实性、完整性的建设工程，履行报批程序时，建设单位应当同时提交该项目的遗产影响评估报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_706626cb4662_13 : Rule :=
  ⟨"遗产区和缓冲区内的建设工程，以及景观控制区内可能影响遗产突出普遍价值及其真实性、完整性的建设工程，履行报批程序时", "建设单位", "", "同时提交该项目的遗产影响评估报告", .duty⟩
theorem rule_706626cb4662_13 (e : Evidence) :
    review check_706626cb4662_13 e = outcome check_706626cb4662_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_706626cb4662_13.context = .yes ∧ e.party check_706626cb4662_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_706626cb4662_13.action = .yes ∧ qualification check_706626cb4662_13 e = .yes :=
  review_iff check_706626cb4662_13 e
example : tests check_706626cb4662_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第三条（节选）　传承弘扬、创新发展“晋江经验”，应当坚持中国共产党的领导，坚持以人民为中心，完整准确全面贯彻新发展理念，服务和融入新发展格局，把握“晋江经验”的时代内涵，把“六个始终坚持”“正确处理好五大关系”贯穿发展的全过程，紧紧咬住实体经济发展不放松。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57af5347c9e1_3 : Rule :=
  ⟨"传承弘扬、创新发展“晋江经验”，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以人民为中心，完整准确全面贯彻新发展理念，服务和融入新发展格局，把握“晋江经验”的时代内涵，把“六个始终坚持”“正确处理好五大关系”贯穿发展的全过程，紧紧咬住实体经济发展不放松", .duty⟩
theorem rule_57af5347c9e1_3 (e : Evidence) :
    review check_57af5347c9e1_3 e = outcome check_57af5347c9e1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_57af5347c9e1_3.context = .yes ∧ e.party check_57af5347c9e1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57af5347c9e1_3.action = .yes ∧ qualification check_57af5347c9e1_3 e = .yes :=
  review_iff check_57af5347c9e1_3 e
example : tests check_57af5347c9e1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第四条（节选）　传承弘扬、创新发展“晋江经验”，应当引导全社会深入践行社会主义核心价值观，诚信谦恭，团结拼搏，开拓创新，营造干部敢为、地方敢闯、企业敢干、群众敢首创的氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57af5347c9e1_4 : Rule :=
  ⟨"传承弘扬、创新发展“晋江经验”，", "本分句依上下文确定的适用主体", "", "引导全社会深入践行社会主义核心价值观，诚信谦恭，团结拼搏，开拓创新，营造干部敢为、地方敢闯、企业敢干、群众敢首创的氛围", .duty⟩
theorem rule_57af5347c9e1_4 (e : Evidence) :
    review check_57af5347c9e1_4 e = outcome check_57af5347c9e1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_57af5347c9e1_4.context = .yes ∧ e.party check_57af5347c9e1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57af5347c9e1_4.action = .yes ∧ qualification check_57af5347c9e1_4 e = .yes :=
  review_iff check_57af5347c9e1_4 e
example : tests check_57af5347c9e1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第九条（节选）　传承弘扬、创新发展“晋江经验”，应当深度融入和服务全国统一大市场建设，推进要素市场化配置综合改革，推动各类资源要素高效配置、经营主体公平竞争、市场潜力充分释放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57af5347c9e1_9 : Rule :=
  ⟨"传承弘扬、创新发展“晋江经验”，", "本分句依上下文确定的适用主体", "", "深度融入和服务全国统一大市场建设，推进要素市场化配置综合改革，推动各类资源要素高效配置、经营主体公平竞争、市场潜力充分释放", .duty⟩
theorem rule_57af5347c9e1_9 (e : Evidence) :
    review check_57af5347c9e1_9 e = outcome check_57af5347c9e1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_57af5347c9e1_9.context = .yes ∧ e.party check_57af5347c9e1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57af5347c9e1_9.action = .yes ∧ qualification check_57af5347c9e1_9 e = .yes :=
  review_iff check_57af5347c9e1_9 e
example : tests check_57af5347c9e1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第十八条（节选）　传承弘扬、创新发展“晋江经验”，应当构建大中小企业相互依存、相互促进的企业发展生态，建设现代化产业体系，巩固壮大实体经济根基。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57af5347c9e1_18 : Rule :=
  ⟨"传承弘扬、创新发展“晋江经验”，", "本分句依上下文确定的适用主体", "", "构建大中小企业相互依存、相互促进的企业发展生态，建设现代化产业体系，巩固壮大实体经济根基", .duty⟩
theorem rule_57af5347c9e1_18 (e : Evidence) :
    review check_57af5347c9e1_18 e = outcome check_57af5347c9e1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_57af5347c9e1_18.context = .yes ∧ e.party check_57af5347c9e1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57af5347c9e1_18.action = .yes ∧ qualification check_57af5347c9e1_18 e = .yes :=
  review_iff check_57af5347c9e1_18 e
example : tests check_57af5347c9e1_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第二十八条（节选）　传承弘扬、创新发展“晋江经验”，应当坚持以科技创新引领新质生产力发展，推动科技创新和产业创新深度融合，推进传统产业转型升级，加快培育具有国际竞争力的新兴产业和未来产业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57af5347c9e1_28 : Rule :=
  ⟨"传承弘扬、创新发展“晋江经验”，", "本分句依上下文确定的适用主体", "", "坚持以科技创新引领新质生产力发展，推动科技创新和产业创新深度融合，推进传统产业转型升级，加快培育具有国际竞争力的新兴产业和未来产业", .duty⟩
theorem rule_57af5347c9e1_28 (e : Evidence) :
    review check_57af5347c9e1_28 e = outcome check_57af5347c9e1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_57af5347c9e1_28.context = .yes ∧ e.party check_57af5347c9e1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57af5347c9e1_28.action = .yes ∧ qualification check_57af5347c9e1_28 e = .yes :=
  review_iff check_57af5347c9e1_28 e
example : tests check_57af5347c9e1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第三十七条（节选）　传承弘扬、创新发展“晋江经验”，应当统筹新型工业化、新型城镇化和乡村全面振兴，促进城乡繁荣发展和共同富裕。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57af5347c9e1_37 : Rule :=
  ⟨"传承弘扬、创新发展“晋江经验”，", "本分句依上下文确定的适用主体", "", "统筹新型工业化、新型城镇化和乡村全面振兴，促进城乡繁荣发展和共同富裕", .duty⟩
theorem rule_57af5347c9e1_37 (e : Evidence) :
    review check_57af5347c9e1_37 e = outcome check_57af5347c9e1_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_57af5347c9e1_37.context = .yes ∧ e.party check_57af5347c9e1_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57af5347c9e1_37.action = .yes ∧ qualification check_57af5347c9e1_37 e = .yes :=
  review_iff check_57af5347c9e1_37 e
example : tests check_57af5347c9e1_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第四十四条（节选）　传承弘扬、创新发展“晋江经验”，应当依法保护民营经济组织及其经营者的合法权益，持续优化营商环境，推动有效市场和有为政府更好结合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57af5347c9e1_44 : Rule :=
  ⟨"传承弘扬、创新发展“晋江经验”，", "本分句依上下文确定的适用主体", "依法", "保护民营经济组织及其经营者的合法权益，持续优化营商环境，推动有效市场和有为政府更好结合", .duty⟩
theorem rule_57af5347c9e1_44 (e : Evidence) :
    review check_57af5347c9e1_44 e = outcome check_57af5347c9e1_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_57af5347c9e1_44.context = .yes ∧ e.party check_57af5347c9e1_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57af5347c9e1_44.action = .yes ∧ qualification check_57af5347c9e1_44 e = .yes :=
  review_iff check_57af5347c9e1_44 e
example : tests check_57af5347c9e1_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二十一条（节选）　确因条件限制，无法按照消防技术标准和规范设置的，县（市、区）人民政府应当组织应急管理、自然资源和规划、住房和城乡建设等主管部门以及消防救援机构制订相应的消防安全保障方案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5233eeaf1b03_21 : Rule :=
  ⟨"确因条件限制，无法按照消防技术标准和规范设置的", "县（市、区）人民政府", "", "组织应急管理、自然资源和规划、住房和城乡建设等主管部门以及消防救援机构制订相应的消防安全保障方案", .duty⟩
theorem rule_5233eeaf1b03_21 (e : Evidence) :
    review check_5233eeaf1b03_21 e = outcome check_5233eeaf1b03_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5233eeaf1b03_21.context = .yes ∧ e.party check_5233eeaf1b03_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5233eeaf1b03_21.action = .yes ∧ qualification check_5233eeaf1b03_21 e = .yes :=
  review_iff check_5233eeaf1b03_21 e
example : tests check_5233eeaf1b03_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三十二条（节选）　农贸市场开办者或者管理者应当加强环境卫生管理，保持环境卫生整洁，对所产生的垃圾及时清扫、分类收集、妥善处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6387b71898a_32 : Rule :=
  ⟨"农贸市场开办者或者管理者", "本分句依上下文确定的适用主体", "", "加强环境卫生管理，保持环境卫生整洁，对所产生的垃圾及时清扫、分类收集、妥善处理", .duty⟩
theorem rule_b6387b71898a_32 (e : Evidence) :
    review check_b6387b71898a_32 e = outcome check_b6387b71898a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6387b71898a_32.context = .yes ∧ e.party check_b6387b71898a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6387b71898a_32.action = .yes ∧ qualification check_b6387b71898a_32 e = .yes :=
  review_iff check_b6387b71898a_32 e
example : tests check_b6387b71898a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三十三条（节选）　宠物在城市道路、公共场所排泄的粪便，其携带者应当即时清除。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6387b71898a_33 : Rule :=
  ⟨"宠物在城市道路、公共场所排泄的粪便，其携带者", "本分句依上下文确定的适用主体", "", "即时清除", .duty⟩
theorem rule_b6387b71898a_33 (e : Evidence) :
    review check_b6387b71898a_33 e = outcome check_b6387b71898a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6387b71898a_33.context = .yes ∧ e.party check_b6387b71898a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6387b71898a_33.action = .yes ∧ qualification check_b6387b71898a_33 e = .yes :=
  review_iff check_b6387b71898a_33 e
example : tests check_b6387b71898a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第十三条（节选）　在海丝史迹缓冲区和建设控制地带内进行建设工程的，工程设计方案应当符合保护规划并依法报请批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65606d3832da_13 : Rule :=
  ⟨"在海丝史迹缓冲区和建设控制地带内进行建设工程的", "工程设计方案", "", "符合保护规划并依法报请批准", .duty⟩
theorem rule_65606d3832da_13 (e : Evidence) :
    review check_65606d3832da_13 e = outcome check_65606d3832da_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_65606d3832da_13.context = .yes ∧ e.party check_65606d3832da_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65606d3832da_13.action = .yes ∧ qualification check_65606d3832da_13 e = .yes :=
  review_iff check_65606d3832da_13 e
example : tests check_65606d3832da_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第十八条（节选）　市、县（市、区）人民政府及其文物行政主管部门应当积极采取措施，抢救、收集和保护与海丝史迹相关的可移动文物，并通过文物行政主管部门指定的文物收藏单位或者根据需求设置专题博物馆进行收藏、保护和展示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65606d3832da_18 : Rule :=
  ⟨"市、县（市、区）人民政府及其文物行政主管部门", "市、县（市、区）人民政府及其文物行政主管部门", "", "积极采取措施，抢救、收集和保护与海丝史迹相关的可移动文物，并通过文物行政主管部门指定的文物收藏单位或者根据需求设置专题博物馆进行收藏、保护和展示", .duty⟩
theorem rule_65606d3832da_18 (e : Evidence) :
    review check_65606d3832da_18 e = outcome check_65606d3832da_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_65606d3832da_18.context = .yes ∧ e.party check_65606d3832da_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65606d3832da_18.action = .yes ∧ qualification check_65606d3832da_18 e = .yes :=
  review_iff check_65606d3832da_18 e
example : tests check_65606d3832da_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
