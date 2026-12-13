import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第四十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作委员会以及县（市、区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出市地方性法规解释的要求，或者依法提出相关法规案。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ddab9aed31ca_43 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作委员会以及县（市、区）人民代表大会常务委员会，", "本分句依上下文确定的适用主体", "", "向市人民代表大会常务委员会提出市地方性法规解释的要求，或者依法提出相关法规案", .choice⟩
theorem rule_ddab9aed31ca_43 (e : Evidence) :
    review check_ddab9aed31ca_43 e = outcome check_ddab9aed31ca_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_ddab9aed31ca_43.context = .yes ∧ e.party check_ddab9aed31ca_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ddab9aed31ca_43.action = .yes ∧ qualification check_ddab9aed31ca_43 e = .yes :=
  review_iff check_ddab9aed31ca_43 e
example : tests check_ddab9aed31ca_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第二十五条（节选）　向无定河流域水体排放含热废水，应当采取措施，保证水体的水温符合水环境质量标准，避免对珍稀濒危水生生物、水产资源造成危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4454751c6179_25 : Rule :=
  ⟨"向无定河流域水体排放含热废水，", "本分句依上下文确定的适用主体", "", "采取措施，保证水体的水温符合水环境质量标准，避免对珍稀濒危水生生物、水产资源造成危害", .duty⟩
theorem rule_4454751c6179_25 (e : Evidence) :
    review check_4454751c6179_25 e = outcome check_4454751c6179_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4454751c6179_25.context = .yes ∧ e.party check_4454751c6179_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4454751c6179_25.action = .yes ∧ qualification check_4454751c6179_25 e = .yes :=
  review_iff check_4454751c6179_25 e
example : tests check_4454751c6179_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第三十条（节选）　加油站等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4454751c6179_30 : Rule :=
  ⟨"加油站等的地下油罐", "本分句依上下文确定的适用主体", "", "使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染", .duty⟩
theorem rule_4454751c6179_30 (e : Evidence) :
    review check_4454751c6179_30 e = outcome check_4454751c6179_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4454751c6179_30.context = .yes ∧ e.party check_4454751c6179_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4454751c6179_30.action = .yes ∧ qualification check_4454751c6179_30 e = .yes :=
  review_iff check_4454751c6179_30 e
example : tests check_4454751c6179_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十三条（节选）　市、县（市、区）人民政府及其有关部门应当科学确定养殖规模，合理优化养殖布局，促进畜禽养殖废弃物无害化处理和资源化利用，防止污染水环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4454751c6179_43 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "科学确定养殖规模，合理优化养殖布局，促进畜禽养殖废弃物无害化处理和资源化利用，防止污染水环境", .duty⟩
theorem rule_4454751c6179_43 (e : Evidence) :
    review check_4454751c6179_43 e = outcome check_4454751c6179_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_4454751c6179_43.context = .yes ∧ e.party check_4454751c6179_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4454751c6179_43.action = .yes ∧ qualification check_4454751c6179_43 e = .yes :=
  review_iff check_4454751c6179_43 e
example : tests check_4454751c6179_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十四条（节选）　工厂化养殖和设置统一排污口的集中连片养殖的单位和其他生产经营者，应当按照规定对养殖尾水自行监测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4454751c6179_44 : Rule :=
  ⟨"工厂化养殖和设置统一排污口的集中连片养殖的单位和其他生产经营者，", "本分句依上下文确定的适用主体", "", "按照规定对养殖尾水自行监测", .duty⟩
theorem rule_4454751c6179_44 (e : Evidence) :
    review check_4454751c6179_44 e = outcome check_4454751c6179_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4454751c6179_44.context = .yes ∧ e.party check_4454751c6179_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4454751c6179_44.action = .yes ∧ qualification check_4454751c6179_44 e = .yes :=
  review_iff check_4454751c6179_44 e
example : tests check_4454751c6179_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十八条（节选）　市、县（市、区）人民政府交通运输、公安等有关部门应当加强在流域饮用水水源保护区内的运输管制措施，严格管理可能威胁饮用水水源安全的物资运输，避免运输过程中污染物的产生、排放或者泄漏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4454751c6179_48 : Rule :=
  ⟨"市、县（市、区）人民政府交通运输、公安等有关部门", "市、县（市、区）人民政府交通运输、公安等有关部门", "", "加强在流域饮用水水源保护区内的运输管制措施，严格管理可能威胁饮用水水源安全的物资运输，避免运输过程中污染物的产生、排放或者泄漏", .duty⟩
theorem rule_4454751c6179_48 (e : Evidence) :
    review check_4454751c6179_48 e = outcome check_4454751c6179_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_4454751c6179_48.context = .yes ∧ e.party check_4454751c6179_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4454751c6179_48.action = .yes ∧ qualification check_4454751c6179_48 e = .yes :=
  review_iff check_4454751c6179_48 e
example : tests check_4454751c6179_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第十七条（节选）　教育、文化和旅游主管部门应当协同推进陕北民歌进校园，鼓励和支持学校因地制宜开展陕北民歌宣传教育，通过开设校本课程，成立陕北民歌社团、兴趣小组以及举办展演展示等形式，培养学生兴趣爱好，增强学生对陕北民歌的认同、传承和弘扬意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec45eede29ec_17 : Rule :=
  ⟨"教育、文化和旅游主管部门", "教育、文化和旅游主管部门", "", "协同推进陕北民歌进校园，鼓励和支持学校因地制宜开展陕北民歌宣传教育，通过开设校本课程，成立陕北民歌社团、兴趣小组以及举办展演展示等形式，培养学生兴趣爱好，增强学生对陕北民歌的认同、传承和弘扬意识", .duty⟩
theorem rule_ec45eede29ec_17 (e : Evidence) :
    review check_ec45eede29ec_17 e = outcome check_ec45eede29ec_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec45eede29ec_17.context = .yes ∧ e.party check_ec45eede29ec_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec45eede29ec_17.action = .yes ∧ qualification check_ec45eede29ec_17 e = .yes :=
  review_iff check_ec45eede29ec_17 e
example : tests check_ec45eede29ec_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
