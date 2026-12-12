import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三十五条（节选）　鼓励原住居民在历史文化名城、名镇、名村和历史文化街区生活，以房屋、资金入股等多种形式参与保护利用和开发建设，享受合理收益。
单项政策用词核对
-/
def check_0e7762a63ea7_35 : Rule :=
  ⟨"", "原住居民在历史文化名城、名镇、名村和历史文化街区生活，以房屋、资金入股等多种形式参与保护利用和开发建设，享受合理收益", .encourage, none⟩
theorem rule_0e7762a63ea7_35 (e : Evidence) (t : Term) :
    review check_0e7762a63ea7_35 e t = .stated ↔
    e.applies check_0e7762a63ea7_35 = .yes ∧ e.matchesTopic check_0e7762a63ea7_35 = .yes ∧
    (t = check_0e7762a63ea7_35.main ∨ check_0e7762a63ea7_35.paired = some t) :=
  stated_iff check_0e7762a63ea7_35 e t
example : tests check_0e7762a63ea7_35 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第七条（节选）　提倡公共场所题词和招牌中的手书字使用规范汉字。
单项政策用词核对
-/
def check_2bb3173de388_7 : Rule :=
  ⟨"", "公共场所题词和招牌中的手书字使用规范汉字", .promote, none⟩
theorem rule_2bb3173de388_7 (e : Evidence) (t : Term) :
    review check_2bb3173de388_7 e t = .stated ↔
    e.applies check_2bb3173de388_7 = .yes ∧ e.matchesTopic check_2bb3173de388_7 = .yes ∧
    (t = check_2bb3173de388_7.main ∨ check_2bb3173de388_7.paired = some t) :=
  stated_iff check_2bb3173de388_7 e t
example : tests check_2bb3173de388_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第二十九条（节选）　鼓励农贸市场、农产品批发市场、餐饮企业以及有条件的社区安装符合标准的厨余垃圾分散处理装置，就地处理厨余垃圾。
单项政策用词核对
-/
def check_199caf521fb5_29 : Rule :=
  ⟨"", "农贸市场、农产品批发市场、餐饮企业以及有条件的社区安装符合标准的厨余垃圾分散处理装置，就地处理厨余垃圾", .encourage, none⟩
theorem rule_199caf521fb5_29 (e : Evidence) (t : Term) :
    review check_199caf521fb5_29 e t = .stated ↔
    e.applies check_199caf521fb5_29 = .yes ∧ e.matchesTopic check_199caf521fb5_29 = .yes ∧
    (t = check_199caf521fb5_29.main ∨ check_199caf521fb5_29.paired = some t) :=
  stated_iff check_199caf521fb5_29 e t
example : tests check_199caf521fb5_29 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第二十条（节选）　鼓励农村基层群众性自治组织加强对农村散居、独居老年人的教育服务，整合乡村教育文化资源，开展适应农村老年人需求的教育活动。
单项政策用词核对
-/
def check_eee2441a15a0_20 : Rule :=
  ⟨"", "农村基层群众性自治组织加强对农村散居、独居老年人的教育服务，整合乡村教育文化资源，开展适应农村老年人需求的教育活动", .encourage, none⟩
theorem rule_eee2441a15a0_20 (e : Evidence) (t : Term) :
    review check_eee2441a15a0_20 e t = .stated ↔
    e.applies check_eee2441a15a0_20 = .yes ∧ e.matchesTopic check_eee2441a15a0_20 = .yes ∧
    (t = check_eee2441a15a0_20.main ∨ check_eee2441a15a0_20.paired = some t) :=
  stated_iff check_eee2441a15a0_20 e t
example : tests check_eee2441a15a0_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
