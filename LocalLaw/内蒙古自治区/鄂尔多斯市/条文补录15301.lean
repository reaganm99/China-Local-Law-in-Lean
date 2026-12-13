import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第十四条（节选）　中小学校、幼儿园校门口规划应当满足学生治安安全、交通安全、接送便捷和应急疏散需要，合理设置家长接送区和临时停车位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b76a7efce8a9_14 : Rule :=
  ⟨"中小学校、幼儿园校门口规划", "中小学校、幼儿园校门口规划", "", "满足学生治安安全、交通安全、接送便捷和应急疏散需要，合理设置家长接送区和临时停车位", .duty⟩
theorem rule_b76a7efce8a9_14 (e : Evidence) :
    review check_b76a7efce8a9_14 e = outcome check_b76a7efce8a9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b76a7efce8a9_14.context = .yes ∧ e.party check_b76a7efce8a9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b76a7efce8a9_14.action = .yes ∧ qualification check_b76a7efce8a9_14 e = .yes :=
  review_iff check_b76a7efce8a9_14 e
example : tests check_b76a7efce8a9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第七十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a8ce6c14dde_72 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_9a8ce6c14dde_72 (e : Evidence) :
    review check_9a8ce6c14dde_72 e = outcome check_9a8ce6c14dde_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a8ce6c14dde_72.context = .yes ∧ e.party check_9a8ce6c14dde_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a8ce6c14dde_72.action = .yes ∧ qualification check_9a8ce6c14dde_72 e = .yes :=
  review_iff check_9a8ce6c14dde_72 e
example : tests check_9a8ce6c14dde_72 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第二十七条（节选）　收费标准应当明确服务项目、收费时段、计价方法和减免费情形等内容；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_445459cded0a_27 : Rule :=
  ⟨"收费标准", "收费标准", "", "明确服务项目、收费时段、计价方法和减免费情形等内容", .duty⟩
theorem rule_445459cded0a_27 (e : Evidence) :
    review check_445459cded0a_27 e = outcome check_445459cded0a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_445459cded0a_27.context = .yes ∧ e.party check_445459cded0a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_445459cded0a_27.action = .yes ∧ qualification check_445459cded0a_27 e = .yes :=
  review_iff check_445459cded0a_27 e
example : tests check_445459cded0a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第二十七条（节选）　接到反映情况的有关部门应当及时处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa6199ec458d_27 : Rule :=
  ⟨"接到反映情况的有关部门", "接到反映情况的有关部门", "", "及时处理", .duty⟩
theorem rule_aa6199ec458d_27 (e : Evidence) :
    review check_aa6199ec458d_27 e = outcome check_aa6199ec458d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa6199ec458d_27.context = .yes ∧ e.party check_aa6199ec458d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa6199ec458d_27.action = .yes ∧ qualification check_aa6199ec458d_27 e = .yes :=
  review_iff check_aa6199ec458d_27 e
example : tests check_aa6199ec458d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第三十三条（节选）　重点管理区内不得从事犬只经营性养殖活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa6199ec458d_33 : Rule :=
  ⟨"重点管理区内", "本分句依上下文确定的适用主体", "", "从事犬只经营性养殖活动", .ban⟩
theorem rule_aa6199ec458d_33 (e : Evidence) :
    review check_aa6199ec458d_33 e = outcome check_aa6199ec458d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa6199ec458d_33.context = .yes ∧ e.party check_aa6199ec458d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa6199ec458d_33.action = .yes ∧ qualification check_aa6199ec458d_33 e = .yes :=
  review_iff check_aa6199ec458d_33 e
example : tests check_aa6199ec458d_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第二十七条（节选）　城市园林绿地保护和管理应当按照国家、自治区、市绿化养护技术规范和标准进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e45be31b32d_27 : Rule :=
  ⟨"城市园林绿地保护和管理", "城市园林绿地保护和管理", "", "按照国家、自治区、市绿化养护技术规范和标准进行", .duty⟩
theorem rule_0e45be31b32d_27 (e : Evidence) :
    review check_0e45be31b32d_27 e = outcome check_0e45be31b32d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e45be31b32d_27.context = .yes ∧ e.party check_0e45be31b32d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e45be31b32d_27.action = .yes ∧ qualification check_0e45be31b32d_27 e = .yes :=
  review_iff check_0e45be31b32d_27 e
example : tests check_0e45be31b32d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第三条（节选）　居民住宅区消防安全管理工作应当贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，将居民住宅区消防安全工作纳入基层社会治理和网格化综合管理范围，增强居民住宅区火灾防控能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_15495d608bd7_3 : Rule :=
  ⟨"居民住宅区消防安全管理工作", "居民住宅区消防安全管理工作", "", "贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，将居民住宅区消防安全工作纳入基层社会治理和网格化综合管理范围，增强居民住宅区火灾防控能力", .duty⟩
theorem rule_15495d608bd7_3 (e : Evidence) :
    review check_15495d608bd7_3 e = outcome check_15495d608bd7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_15495d608bd7_3.context = .yes ∧ e.party check_15495d608bd7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15495d608bd7_3.action = .yes ∧ qualification check_15495d608bd7_3 e = .yes :=
  review_iff check_15495d608bd7_3 e
example : tests check_15495d608bd7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第十七条（节选）　市、旗区、苏木乡镇（街道）社会治安综合治理中心应当按照国家建设与管理规范进行标准化建设和规范化管理，整合社会治理资源，创新社会治理方式，发挥社会治理实战化平台作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d709e33ad1e_17 : Rule :=
  ⟨"市、旗区、苏木乡镇（街道）社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "按照国家建设与管理规范进行标准化建设和规范化管理，整合社会治理资源，创新社会治理方式，发挥社会治理实战化平台作用", .duty⟩
theorem rule_3d709e33ad1e_17 (e : Evidence) :
    review check_3d709e33ad1e_17 e = outcome check_3d709e33ad1e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d709e33ad1e_17.context = .yes ∧ e.party check_3d709e33ad1e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d709e33ad1e_17.action = .yes ∧ qualification check_3d709e33ad1e_17 e = .yes :=
  review_iff check_3d709e33ad1e_17 e
example : tests check_3d709e33ad1e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三十条（节选）　公安机关、邮政管理、交通运输等相关部门应当加强对寄递物流企业执行安全管理制度情况的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d709e33ad1e_30 : Rule :=
  ⟨"公安机关、邮政管理、交通运输等相关部门", "公安机关、邮政管理、交通运输等相关部门", "", "加强对寄递物流企业执行安全管理制度情况的监督检查", .duty⟩
theorem rule_3d709e33ad1e_30 (e : Evidence) :
    review check_3d709e33ad1e_30 e = outcome check_3d709e33ad1e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d709e33ad1e_30.context = .yes ∧ e.party check_3d709e33ad1e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d709e33ad1e_30.action = .yes ∧ qualification check_3d709e33ad1e_30 e = .yes :=
  review_iff check_3d709e33ad1e_30 e
example : tests check_3d709e33ad1e_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十条（节选）　市人民政府应当建立以市场为主导、产学研用深度融合的关键核心技术攻关机制，支持和引导企业、高等学校、科研机构等重点突破智能传感器、自动驾驶算法、车载操作系统等领域关键核心技术，推动智能网联汽车领域重大科技成果产业化应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f34818534d4b_10 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "建立以市场为主导、产学研用深度融合的关键核心技术攻关机制，支持和引导企业、高等学校、科研机构等重点突破智能传感器、自动驾驶算法、车载操作系统等领域关键核心技术，推动智能网联汽车领域重大科技成果产业化应用", .duty⟩
theorem rule_f34818534d4b_10 (e : Evidence) :
    review check_f34818534d4b_10 e = outcome check_f34818534d4b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f34818534d4b_10.context = .yes ∧ e.party check_f34818534d4b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f34818534d4b_10.action = .yes ∧ qualification check_f34818534d4b_10 e = .yes :=
  review_iff check_f34818534d4b_10 e
example : tests check_f34818534d4b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第二十条（节选）　学龄前儿童和行动不便乘用人乘用电梯应当有专人陪同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7071c553e9c2_20 : Rule :=
  ⟨"学龄前儿童和行动不便乘用人乘用电梯", "本分句依上下文确定的适用主体", "", "有专人陪同", .duty⟩
theorem rule_7071c553e9c2_20 (e : Evidence) :
    review check_7071c553e9c2_20 e = outcome check_7071c553e9c2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7071c553e9c2_20.context = .yes ∧ e.party check_7071c553e9c2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7071c553e9c2_20.action = .yes ∧ qualification check_7071c553e9c2_20 e = .yes :=
  review_iff check_7071c553e9c2_20 e
example : tests check_7071c553e9c2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第十九条（节选）　市、旗区人民政府应当在黄河河道管理范围的相连地域划定堤防安全保护区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_149fc2916d13_19 : Rule :=
  ⟨"市、旗区人民政府", "市、旗区人民政府", "", "在黄河河道管理范围的相连地域划定堤防安全保护区", .duty⟩
theorem rule_149fc2916d13_19 (e : Evidence) :
    review check_149fc2916d13_19 e = outcome check_149fc2916d13_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_149fc2916d13_19.context = .yes ∧ e.party check_149fc2916d13_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_149fc2916d13_19.action = .yes ∧ qualification check_149fc2916d13_19 e = .yes :=
  review_iff check_149fc2916d13_19 e
example : tests check_149fc2916d13_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
