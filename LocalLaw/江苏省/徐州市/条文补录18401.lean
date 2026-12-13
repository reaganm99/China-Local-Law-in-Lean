import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第十二条（节选）　市规划部门应当会同城市管理行政主管部门、公安机关交通管理部门，
首项明确行为的履行义务
-/
def check_afc6089e8fc8_12 : Rule :=
  ⟨"本条适用范围与共同条件", "市规划部门", "", "会同城市管理行政主管部门、公安机关交通管理部门", .duty⟩
theorem rule_afc6089e8fc8_12 (e : Evidence) :
    review check_afc6089e8fc8_12 e = outcome check_afc6089e8fc8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_afc6089e8fc8_12.context = .yes ∧ e.party check_afc6089e8fc8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afc6089e8fc8_12.action = .yes ∧ qualification check_afc6089e8fc8_12 e = .yes :=
  review_iff check_afc6089e8fc8_12 e
example : tests check_afc6089e8fc8_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第三十三条（节选）　举行重大活动或者遇有突发公共事件，城市管理行政主管部门可以会同公安机关交通管理部门设置停车场所，
首项明确行为的选择办理
-/
def check_afc6089e8fc8_33 : Rule :=
  ⟨"举行重大活动或者遇有突发公共事件", "城市管理行政主管部门", "", "会同公安机关交通管理部门设置停车场所", .choice⟩
theorem rule_afc6089e8fc8_33 (e : Evidence) :
    review check_afc6089e8fc8_33 e = outcome check_afc6089e8fc8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_afc6089e8fc8_33.context = .yes ∧ e.party check_afc6089e8fc8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afc6089e8fc8_33.action = .yes ∧ qualification check_afc6089e8fc8_33 e = .yes :=
  review_iff check_afc6089e8fc8_33 e
example : tests check_afc6089e8fc8_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第四十一条（节选）　供水单位抢修供水设施时，应当同时告知公安、交通、城市管理、供电等部门，
首项明确行为的履行义务
-/
def check_150bbff7aa16_41 : Rule :=
  ⟨"供水单位抢修供水设施时，", "本分句依上下文确定的适用主体", "", "同时告知公安、交通、城市管理、供电等部门", .duty⟩
theorem rule_150bbff7aa16_41 (e : Evidence) :
    review check_150bbff7aa16_41 e = outcome check_150bbff7aa16_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_150bbff7aa16_41.context = .yes ∧ e.party check_150bbff7aa16_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_150bbff7aa16_41.action = .yes ∧ qualification check_150bbff7aa16_41 e = .yes :=
  review_iff check_150bbff7aa16_41 e
example : tests check_150bbff7aa16_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第五十二条（节选）　违反本条例第十九条、第三十二条第一项的规定，已经或者将破坏饮用水水源的，城乡供水主管部门可以要求当事人限期清除，
首项明确行为的选择办理
-/
def check_150bbff7aa16_52 : Rule :=
  ⟨"违反本条例第十九条、第三十二条第一项的规定，已经或者将破坏饮用水水源的", "城乡供水主管部门", "", "要求当事人限期清除", .choice⟩
theorem rule_150bbff7aa16_52 (e : Evidence) :
    review check_150bbff7aa16_52 e = outcome check_150bbff7aa16_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_150bbff7aa16_52.context = .yes ∧ e.party check_150bbff7aa16_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_150bbff7aa16_52.action = .yes ∧ qualification check_150bbff7aa16_52 e = .yes :=
  review_iff check_150bbff7aa16_52 e
example : tests check_150bbff7aa16_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第五条（节选）　自然资源和规划主管部门应当建立城乡规划信息平台，
首项明确行为的履行义务
-/
def check_759c76a728db_5 : Rule :=
  ⟨"本条适用范围与共同条件", "自然资源和规划主管部门", "", "建立城乡规划信息平台", .duty⟩
theorem rule_759c76a728db_5 (e : Evidence) :
    review check_759c76a728db_5 e = outcome check_759c76a728db_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_759c76a728db_5.context = .yes ∧ e.party check_759c76a728db_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_759c76a728db_5.action = .yes ∧ qualification check_759c76a728db_5 e = .yes :=
  review_iff check_759c76a728db_5 e
example : tests check_759c76a728db_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第九条（节选）　城市地下空间开发利用专项规划应当包括发展战略、开发利用现状、开发利用的控制和引导、总体规模、需求预测、空间布局、分层利用、地上地下空间一体化安排、重点地区范围、近期建设目标、开发步骤等内容，
首项明确行为的履行义务
-/
def check_54790fd5b64a_9 : Rule :=
  ⟨"本条适用范围与共同条件", "城市地下空间开发利用专项规划", "", "包括发展战略、开发利用现状、开发利用的控制和引导、总体规模、需求预测、空间布局、分层利用、地上地下空间一体化安排、重点地区范围、近期建设目标、开发步骤等内容", .duty⟩
theorem rule_54790fd5b64a_9 (e : Evidence) :
    review check_54790fd5b64a_9 e = outcome check_54790fd5b64a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_54790fd5b64a_9.context = .yes ∧ e.party check_54790fd5b64a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54790fd5b64a_9.action = .yes ∧ qualification check_54790fd5b64a_9 e = .yes :=
  review_iff check_54790fd5b64a_9 e
example : tests check_54790fd5b64a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第二十六条（节选）　个人信息相关数据的流通使用，应当依法取得个人同意或者进行不可复原的匿名化处理，
首项明确行为的履行义务
-/
def check_bbd1aecc70a7_26 : Rule :=
  ⟨"个人信息相关数据的流通使用，", "本分句依上下文确定的适用主体", "依法", "取得个人同意或者进行不可复原的匿名化处理", .duty⟩
theorem rule_bbd1aecc70a7_26 (e : Evidence) :
    review check_bbd1aecc70a7_26 e = outcome check_bbd1aecc70a7_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbd1aecc70a7_26.context = .yes ∧ e.party check_bbd1aecc70a7_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbd1aecc70a7_26.action = .yes ∧ qualification check_bbd1aecc70a7_26 e = .yes :=
  review_iff check_bbd1aecc70a7_26 e
example : tests check_bbd1aecc70a7_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十六条（节选）　市、县（市、区）人民政府及其有关部门应当推动高等学校、医疗卫生机构、医药企业协同联动，
首项明确行为的履行义务
-/
def check_bbd1aecc70a7_36 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府及其有关部门", "", "推动高等学校、医疗卫生机构、医药企业协同联动", .duty⟩
theorem rule_bbd1aecc70a7_36 (e : Evidence) :
    review check_bbd1aecc70a7_36 e = outcome check_bbd1aecc70a7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbd1aecc70a7_36.context = .yes ∧ e.party check_bbd1aecc70a7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbd1aecc70a7_36.action = .yes ∧ qualification check_bbd1aecc70a7_36 e = .yes :=
  review_iff check_bbd1aecc70a7_36 e
example : tests check_bbd1aecc70a7_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当制定消防救援物资应急保障方案，
首项明确行为的履行义务
-/
def check_352ab8a51149_29 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府及其有关部门", "", "制定消防救援物资应急保障方案", .duty⟩
theorem rule_352ab8a51149_29 (e : Evidence) :
    review check_352ab8a51149_29 e = outcome check_352ab8a51149_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_352ab8a51149_29.context = .yes ∧ e.party check_352ab8a51149_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_352ab8a51149_29.action = .yes ∧ qualification check_352ab8a51149_29 e = .yes :=
  review_iff check_352ab8a51149_29 e
example : tests check_352ab8a51149_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
