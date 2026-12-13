import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关的设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72594047bd5b_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关的设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_72594047bd5b_10 (e : Evidence) :
    review check_72594047bd5b_10 e = outcome check_72594047bd5b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_72594047bd5b_10.context = .yes ∧ e.party check_72594047bd5b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72594047bd5b_10.action = .yes ∧ qualification check_72594047bd5b_10 e = .yes :=
  review_iff check_72594047bd5b_10 e
example : tests check_72594047bd5b_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第二十条（节选）　重点管理区内，个人接收临时寄养犬只，应当具有完全民事行为能力并有固定居所，且寄养犬只已办理养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f16a70cecd1a_20 : Rule :=
  ⟨"重点管理区内，个人接收临时寄养犬只，", "本分句依上下文确定的适用主体", "", "具有完全民事行为能力并有固定居所，且寄养犬只已办理养犬登记", .duty⟩
theorem rule_f16a70cecd1a_20 (e : Evidence) :
    review check_f16a70cecd1a_20 e = outcome check_f16a70cecd1a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f16a70cecd1a_20.context = .yes ∧ e.party check_f16a70cecd1a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f16a70cecd1a_20.action = .yes ∧ qualification check_f16a70cecd1a_20 e = .yes :=
  review_iff check_f16a70cecd1a_20 e
example : tests check_f16a70cecd1a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第二十一条（节选）　携带未在本市登记的犬只进入本市重点管理区停留超过三十日的，应当自三十日届满之日起申请登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f16a70cecd1a_21 : Rule :=
  ⟨"携带未在本市登记的犬只进入本市重点管理区停留超过三十日的，", "本分句依上下文确定的适用主体", "", "自三十日届满之日起申请登记", .duty⟩
theorem rule_f16a70cecd1a_21 (e : Evidence) :
    review check_f16a70cecd1a_21 e = outcome check_f16a70cecd1a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f16a70cecd1a_21.context = .yes ∧ e.party check_f16a70cecd1a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f16a70cecd1a_21.action = .yes ∧ qualification check_f16a70cecd1a_21 e = .yes :=
  review_iff check_f16a70cecd1a_21 e
example : tests check_f16a70cecd1a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第三十五条（节选）　县（市、区）人民政府应当设立规模适当的犬只收容留检场所，探索构建政府购买收容留检服务机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f16a70cecd1a_35 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "设立规模适当的犬只收容留检场所，探索构建政府购买收容留检服务机制", .duty⟩
theorem rule_f16a70cecd1a_35 (e : Evidence) :
    review check_f16a70cecd1a_35 e = outcome check_f16a70cecd1a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f16a70cecd1a_35.context = .yes ∧ e.party check_f16a70cecd1a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f16a70cecd1a_35.action = .yes ∧ qualification check_f16a70cecd1a_35 e = .yes :=
  review_iff check_f16a70cecd1a_35 e
example : tests check_f16a70cecd1a_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第十二条（节选）　建（构）筑物的所有权人可以向市、县（市）人民政府住房和城乡建设主管部门申请历史建筑认定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08d775fd3901_12 : Rule :=
  ⟨"建（构）筑物的所有权人", "建（构）筑物的所有权人", "", "向市、县（市）人民政府住房和城乡建设主管部门申请历史建筑认定", .choice⟩
theorem rule_08d775fd3901_12 (e : Evidence) :
    review check_08d775fd3901_12 e = outcome check_08d775fd3901_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_08d775fd3901_12.context = .yes ∧ e.party check_08d775fd3901_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08d775fd3901_12.action = .yes ∧ qualification check_08d775fd3901_12 e = .yes :=
  review_iff check_08d775fd3901_12 e
example : tests check_08d775fd3901_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第二十三条（节选）　确因保护需要，无法按照标准、规范设置的，应当由市、县（市、区）人民政府消防救援机构会同相关部门制定相应的防火安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08d775fd3901_23 : Rule :=
  ⟨"确因保护需要，无法按照标准、规范设置的，", "本分句依上下文确定的适用主体", "", "由市、县（市、区）人民政府消防救援机构会同相关部门制定相应的防火安全措施", .duty⟩
theorem rule_08d775fd3901_23 (e : Evidence) :
    review check_08d775fd3901_23 e = outcome check_08d775fd3901_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_08d775fd3901_23.context = .yes ∧ e.party check_08d775fd3901_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08d775fd3901_23.action = .yes ∧ qualification check_08d775fd3901_23 e = .yes :=
  review_iff check_08d775fd3901_23 e
example : tests check_08d775fd3901_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第二十四条（节选）　在历史建筑上设置广告、招牌、景观照明、空调外机、遮雨（阳）篷等外部设施的，应当符合历史建筑保护手册的要求，并与历史建筑的外部风貌相协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08d775fd3901_24 : Rule :=
  ⟨"在历史建筑上设置广告、招牌、景观照明、空调外机、遮雨（阳）篷等外部设施的，", "本分句依上下文确定的适用主体", "", "符合历史建筑保护手册的要求，并与历史建筑的外部风貌相协调", .duty⟩
theorem rule_08d775fd3901_24 (e : Evidence) :
    review check_08d775fd3901_24 e = outcome check_08d775fd3901_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_08d775fd3901_24.context = .yes ∧ e.party check_08d775fd3901_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08d775fd3901_24.action = .yes ∧ qualification check_08d775fd3901_24 e = .yes :=
  review_iff check_08d775fd3901_24 e
example : tests check_08d775fd3901_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十七条（节选）　向水体排放含热废水，应当采取措施，保证水体的水温符合水生态环境质量标准，避免对珍稀濒危水生生物、水产资源造成危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_958467b713fd_27 : Rule :=
  ⟨"向水体排放含热废水，", "本分句依上下文确定的适用主体", "", "采取措施，保证水体的水温符合水生态环境质量标准，避免对珍稀濒危水生生物、水产资源造成危害", .duty⟩
theorem rule_958467b713fd_27 (e : Evidence) :
    review check_958467b713fd_27 e = outcome check_958467b713fd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_958467b713fd_27.context = .yes ∧ e.party check_958467b713fd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_958467b713fd_27.action = .yes ∧ qualification check_958467b713fd_27 e = .yes :=
  review_iff check_958467b713fd_27 e
example : tests check_958467b713fd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第三十四条（节选）　水产养殖尾水排放应当符合相关规定和标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_958467b713fd_34 : Rule :=
  ⟨"水产养殖尾水排放", "本分句依上下文确定的适用主体", "", "符合相关规定和标准", .duty⟩
theorem rule_958467b713fd_34 (e : Evidence) :
    review check_958467b713fd_34 e = outcome check_958467b713fd_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_958467b713fd_34.context = .yes ∧ e.party check_958467b713fd_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_958467b713fd_34.action = .yes ∧ qualification check_958467b713fd_34 e = .yes :=
  review_iff check_958467b713fd_34 e
example : tests check_958467b713fd_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
