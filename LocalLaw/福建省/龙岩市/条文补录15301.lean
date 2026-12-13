import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第十条（节选）　中小学校、幼儿园的选址和规划设计，应当充分考虑校舍地质环境安全状况等因素，选择交通便捷、地形开阔、阳光充足、环境适宜、地质条件较好、建设成本较低、远离污染源的地段，符合国家和本省对山体滑坡、崩塌、泥石流、地面塌陷以及洪水、台风、火灾、雷击、地震等灾害的防险避灾安全要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7629b2acbbe3_10 : Rule :=
  ⟨"中小学校、幼儿园的选址和规划设计，", "本分句依上下文确定的适用主体", "", "充分考虑校舍地质环境安全状况等因素，选择交通便捷、地形开阔、阳光充足、环境适宜、地质条件较好、建设成本较低、远离污染源的地段，符合国家和本省对山体滑坡、崩塌、泥石流、地面塌陷以及洪水、台风、火灾、雷击、地震等灾害的防险避灾安全要求", .duty⟩
theorem rule_7629b2acbbe3_10 (e : Evidence) :
    review check_7629b2acbbe3_10 e = outcome check_7629b2acbbe3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7629b2acbbe3_10.context = .yes ∧ e.party check_7629b2acbbe3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7629b2acbbe3_10.action = .yes ∧ qualification check_7629b2acbbe3_10 e = .yes :=
  review_iff check_7629b2acbbe3_10 e
example : tests check_7629b2acbbe3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第四十二条（节选）　法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，经主任会议决定，可以暂不交付表决，交法制委员会进一步审议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b974e8d83f89_42 : Rule :=
  ⟨"法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，经主任会议决定，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交法制委员会进一步审议", .choice⟩
theorem rule_b974e8d83f89_42 (e : Evidence) :
    review check_b974e8d83f89_42 e = outcome check_b974e8d83f89_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b974e8d83f89_42.context = .yes ∧ e.party check_b974e8d83f89_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b974e8d83f89_42.action = .yes ∧ qualification check_b974e8d83f89_42 e = .yes :=
  review_iff check_b974e8d83f89_42 e
example : tests check_b974e8d83f89_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b974e8d83f89_69 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_b974e8d83f89_69 (e : Evidence) :
    review check_b974e8d83f89_69 e = outcome check_b974e8d83f89_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_b974e8d83f89_69.context = .yes ∧ e.party check_b974e8d83f89_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b974e8d83f89_69.action = .yes ∧ qualification check_b974e8d83f89_69 e = .yes :=
  review_iff check_b974e8d83f89_69 e
example : tests check_b974e8d83f89_69 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二十八条（节选）　擅自砍伐或者移植造成树木死亡的，行为人应当在城市绿化主管部门指定的地点按照三至五倍的株数补种同种同质树木。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27b322dc3cb1_28 : Rule :=
  ⟨"擅自砍伐或者移植造成树木死亡的，行为人", "本分句依上下文确定的适用主体", "", "在城市绿化主管部门指定的地点按照三至五倍的株数补种同种同质树木", .duty⟩
theorem rule_27b322dc3cb1_28 (e : Evidence) :
    review check_27b322dc3cb1_28 e = outcome check_27b322dc3cb1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_27b322dc3cb1_28.context = .yes ∧ e.party check_27b322dc3cb1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27b322dc3cb1_28.action = .yes ∧ qualification check_27b322dc3cb1_28 e = .yes :=
  review_iff check_27b322dc3cb1_28 e
example : tests check_27b322dc3cb1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第十三条（节选）　因举办重大活动、应急管理等公共利益需要，商业户外广告设置人应当按照当地人民政府以及有关部门的统一部署发布公益广告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3da722b0da77_13 : Rule :=
  ⟨"因举办重大活动、应急管理等公共利益需要，商业户外广告设置人", "本分句依上下文确定的适用主体", "", "按照当地人民政府以及有关部门的统一部署发布公益广告", .duty⟩
theorem rule_3da722b0da77_13 (e : Evidence) :
    review check_3da722b0da77_13 e = outcome check_3da722b0da77_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3da722b0da77_13.context = .yes ∧ e.party check_3da722b0da77_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3da722b0da77_13.action = .yes ∧ qualification check_3da722b0da77_13 e = .yes :=
  review_iff check_3da722b0da77_13 e
example : tests check_3da722b0da77_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第二十一条（节选）　城市建成区内以及城乡规划确定的项目用地范围内的裸露土地，应当进行绿化；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87d2ab12bcb9_21 : Rule :=
  ⟨"城市建成区内以及城乡规划确定的项目用地范围内的裸露土地，", "本分句依上下文确定的适用主体", "", "进行绿化", .duty⟩
theorem rule_87d2ab12bcb9_21 (e : Evidence) :
    review check_87d2ab12bcb9_21 e = outcome check_87d2ab12bcb9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_87d2ab12bcb9_21.context = .yes ∧ e.party check_87d2ab12bcb9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87d2ab12bcb9_21.action = .yes ∧ qualification check_87d2ab12bcb9_21 e = .yes :=
  review_iff check_87d2ab12bcb9_21 e
example : tests check_87d2ab12bcb9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第十三条（节选）　公安机关交通管理部门应当对互联网租赁电动自行车核发非机动车专用号牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d4b833aeb67_13 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "对互联网租赁电动自行车核发非机动车专用号牌", .duty⟩
theorem rule_0d4b833aeb67_13 (e : Evidence) :
    review check_0d4b833aeb67_13 e = outcome check_0d4b833aeb67_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d4b833aeb67_13.context = .yes ∧ e.party check_0d4b833aeb67_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d4b833aeb67_13.action = .yes ∧ qualification check_0d4b833aeb67_13 e = .yes :=
  review_iff check_0d4b833aeb67_13 e
example : tests check_0d4b833aeb67_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
