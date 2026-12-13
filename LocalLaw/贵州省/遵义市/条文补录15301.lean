import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第四十四条（节选）　本市各级国家机关、企业事业单位和社会组织，应当利用红色文化遗址开展爱国主义和革命传统教育，组织开展多种形式的双拥共建活动，尊重和关怀军人军属，培育拥军优属的良好社会风尚。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44cd8f29d895_44 : Rule :=
  ⟨"本市各级国家机关、企业事业单位和社会组织，", "本分句依上下文确定的适用主体", "", "利用红色文化遗址开展爱国主义和革命传统教育，组织开展多种形式的双拥共建活动，尊重和关怀军人军属，培育拥军优属的良好社会风尚", .duty⟩
theorem rule_44cd8f29d895_44 (e : Evidence) :
    review check_44cd8f29d895_44 e = outcome check_44cd8f29d895_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_44cd8f29d895_44.context = .yes ∧ e.party check_44cd8f29d895_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44cd8f29d895_44.action = .yes ∧ qualification check_44cd8f29d895_44 e = .yes :=
  review_iff check_44cd8f29d895_44 e
example : tests check_44cd8f29d895_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第三十条（节选）　农村公路养护施工产生的废弃物，应当进行分类收集、综合利用、无害化处置，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be816bd445be_30 : Rule :=
  ⟨"农村公路养护施工产生的废弃物，", "本分句依上下文确定的适用主体", "", "进行分类收集、综合利用、无害化处置，防止污染环境", .duty⟩
theorem rule_be816bd445be_30 (e : Evidence) :
    review check_be816bd445be_30 e = outcome check_be816bd445be_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_be816bd445be_30.context = .yes ∧ e.party check_be816bd445be_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be816bd445be_30.action = .yes ∧ qualification check_be816bd445be_30 e = .yes :=
  review_iff check_be816bd445be_30 e
example : tests check_be816bd445be_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第九条（节选）　市、县级精神文明建设指导工作机构指导各行业在公共场所设立文明劝导岗，鼓励和支持志愿服务者在交通出行、餐饮娱乐、医疗服务、商业贸易等重点领域开展文明劝导工作，相关管理者、经营者应当为文明劝导工作提供场所或者其他便利条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8df35d46570e_9 : Rule :=
  ⟨"市、县级精神文明建设指导工作机构指导各行业在公共场所设立文明劝导岗，鼓励和支持志愿服务者在交通出行、餐饮娱乐、医疗服务、商业贸易等重点领域开展文明劝导工作", "相关管理者、经营者", "", "为文明劝导工作提供场所或者其他便利条件", .duty⟩
theorem rule_8df35d46570e_9 (e : Evidence) :
    review check_8df35d46570e_9 e = outcome check_8df35d46570e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8df35d46570e_9.context = .yes ∧ e.party check_8df35d46570e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8df35d46570e_9.action = .yes ∧ qualification check_8df35d46570e_9 e = .yes :=
  review_iff check_8df35d46570e_9 e
example : tests check_8df35d46570e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第二十九条（节选）　管道燃气用户需要改装、迁移燃气计量表后的燃气设施，应当委托管道燃气经营者或者燃气燃烧器具安装维修企业实施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d130ce14541_29 : Rule :=
  ⟨"管道燃气用户需要改装、迁移燃气计量表后的燃气设施，", "本分句依上下文确定的适用主体", "", "委托管道燃气经营者或者燃气燃烧器具安装维修企业实施", .duty⟩
theorem rule_4d130ce14541_29 (e : Evidence) :
    review check_4d130ce14541_29 e = outcome check_4d130ce14541_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d130ce14541_29.context = .yes ∧ e.party check_4d130ce14541_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d130ce14541_29.action = .yes ∧ qualification check_4d130ce14541_29 e = .yes :=
  review_iff check_4d130ce14541_29 e
example : tests check_4d130ce14541_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十一条（节选）　市、县级人民政府应当健全农业科技研发、成果转化、评价激励和利益分享机制，统筹实施科技强农工程，积极发展智慧农业，提升农业科技水平和技术应用能力，加快农业数智化转型升级。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6e353f3c5383_21 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "健全农业科技研发、成果转化、评价激励和利益分享机制，统筹实施科技强农工程，积极发展智慧农业，提升农业科技水平和技术应用能力，加快农业数智化转型升级", .duty⟩
theorem rule_6e353f3c5383_21 (e : Evidence) :
    review check_6e353f3c5383_21 e = outcome check_6e353f3c5383_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e353f3c5383_21.context = .yes ∧ e.party check_6e353f3c5383_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e353f3c5383_21.action = .yes ∧ qualification check_6e353f3c5383_21 e = .yes :=
  review_iff check_6e353f3c5383_21 e
example : tests check_6e353f3c5383_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十六条（节选）　市、县级人民政府应当健全农业保险支持政策，完善保险保费补贴机制，扩大保险覆盖面、提升保障水平，加强政策宣传引导，支持农民和农业经营主体依法自愿参加农业保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6e353f3c5383_26 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "健全农业保险支持政策，完善保险保费补贴机制，扩大保险覆盖面、提升保障水平，加强政策宣传引导，支持农民和农业经营主体依法自愿参加农业保险", .duty⟩
theorem rule_6e353f3c5383_26 (e : Evidence) :
    review check_6e353f3c5383_26 e = outcome check_6e353f3c5383_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e353f3c5383_26.context = .yes ∧ e.party check_6e353f3c5383_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e353f3c5383_26.action = .yes ∧ qualification check_6e353f3c5383_26 e = .yes :=
  review_iff check_6e353f3c5383_26 e
example : tests check_6e353f3c5383_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第十四条（节选）　对濒临灭失、毁损或者存在坍塌、损坏、灭失等重大安全隐患的红色文化遗存，文化和旅游（文物）、退役军人事务、自然资源、住房城乡建设以及党史、档案等部门或者单位，应当按照各自职责及时组织开展抢救性保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_450d4ff73c7e_14 : Rule :=
  ⟨"对濒临灭失、毁损或者存在坍塌、损坏、灭失等重大安全隐患的红色文化遗存，文化和旅游（文物）、退役军人事务、自然资源、住房城乡建设以及党史、档案等部门或者单位，", "本分句依上下文确定的适用主体", "", "按照各自职责及时组织开展抢救性保护", .duty⟩
theorem rule_450d4ff73c7e_14 (e : Evidence) :
    review check_450d4ff73c7e_14 e = outcome check_450d4ff73c7e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_450d4ff73c7e_14.context = .yes ∧ e.party check_450d4ff73c7e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_450d4ff73c7e_14.action = .yes ∧ qualification check_450d4ff73c7e_14 e = .yes :=
  review_iff check_450d4ff73c7e_14 e
example : tests check_450d4ff73c7e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
