import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第二十三条（节选）　对规范性文件进行审查研究，可以向制定机关、审查要求或者审查建议提起人了解有关情况，要求其补充有关材料；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d27038124b3_23 : Rule :=
  ⟨"对规范性文件进行审查研究，", "本分句依上下文确定的适用主体", "", "向制定机关、审查要求或者审查建议提起人了解有关情况，要求其补充有关材料", .choice⟩
theorem rule_3d27038124b3_23 (e : Evidence) :
    review check_3d27038124b3_23 e = outcome check_3d27038124b3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d27038124b3_23.context = .yes ∧ e.party check_3d27038124b3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d27038124b3_23.action = .yes ∧ qualification check_3d27038124b3_23 e = .yes :=
  review_iff check_3d27038124b3_23 e
example : tests check_3d27038124b3_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十三条（节选）　对承担关键核心技术攻关项目的科技领军企业，可以运用财政资金予以相应的奖励或者补助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_736701d5a470_13 : Rule :=
  ⟨"对承担关键核心技术攻关项目的科技领军企业，", "本分句依上下文确定的适用主体", "", "运用财政资金予以相应的奖励或者补助", .choice⟩
theorem rule_736701d5a470_13 (e : Evidence) :
    review check_736701d5a470_13 e = outcome check_736701d5a470_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_736701d5a470_13.context = .yes ∧ e.party check_736701d5a470_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_736701d5a470_13.action = .yes ∧ qualification check_736701d5a470_13 e = .yes :=
  review_iff check_736701d5a470_13 e
example : tests check_736701d5a470_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第四十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出市地方性法规解释的要求，或者依法提出相关法规案。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6cb0dcf265d9_46 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作委员会以及县（市、区）人民代表大会常务委员会", "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作委员会以及县（市、区）人民代表大会常务委员会", "", "向市人民代表大会常务委员会提出市地方性法规解释的要求，或者依法提出相关法规案", .choice⟩
theorem rule_6cb0dcf265d9_46 (e : Evidence) :
    review check_6cb0dcf265d9_46 e = outcome check_6cb0dcf265d9_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cb0dcf265d9_46.context = .yes ∧ e.party check_6cb0dcf265d9_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cb0dcf265d9_46.action = .yes ∧ qualification check_6cb0dcf265d9_46 e = .yes :=
  review_iff check_6cb0dcf265d9_46 e
example : tests check_6cb0dcf265d9_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第二十九条（节选）　犬只伤害他人的，养犬人或者管理人应当立即将被伤害者送医疗卫生机构诊治，将犬只伤人情况报送公安机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c3326efec32_29 : Rule :=
  ⟨"犬只伤害他人的", "养犬人或者管理人", "立即", "将被伤害者送医疗卫生机构诊治，将犬只伤人情况报送公安机关", .duty⟩
theorem rule_8c3326efec32_29 (e : Evidence) :
    review check_8c3326efec32_29 e = outcome check_8c3326efec32_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3326efec32_29.context = .yes ∧ e.party check_8c3326efec32_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3326efec32_29.action = .yes ∧ qualification check_8c3326efec32_29 e = .yes :=
  review_iff check_8c3326efec32_29 e
example : tests check_8c3326efec32_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第四十六条（节选）　向大气排放恶臭气体的企业事业单位和其他生产经营者，应当科学选址，设置合理的防护距离，安装净化装置或者采取其他措施，防止恶臭气体排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56768805f4ca_46 : Rule :=
  ⟨"向大气排放恶臭气体的企业事业单位和其他生产经营者，", "本分句依上下文确定的适用主体", "", "科学选址，设置合理的防护距离，安装净化装置或者采取其他措施，防止恶臭气体排放", .duty⟩
theorem rule_56768805f4ca_46 (e : Evidence) :
    review check_56768805f4ca_46 e = outcome check_56768805f4ca_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_56768805f4ca_46.context = .yes ∧ e.party check_56768805f4ca_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56768805f4ca_46.action = .yes ∧ qualification check_56768805f4ca_46 e = .yes :=
  review_iff check_56768805f4ca_46 e
example : tests check_56768805f4ca_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
