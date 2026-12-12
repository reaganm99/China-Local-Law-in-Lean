import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第七条（节选）　任何单位和个人都有权揭发、检举违反村镇规划建设管理法律、法规的行为。
并列主体权利核对
-/
def check_19385eb33238_7 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "揭发、检举违反村镇规划建设管理法律、法规的行为"⟩
theorem rule_19385eb33238_7 (e : Evidence) (p : Party) :
    review check_19385eb33238_7 e p = .excepted ↔ named check_19385eb33238_7 p ∧
      (e check_19385eb33238_7).scope = .yes ∧ (e check_19385eb33238_7).exception p = .yes :=
  exception_iff check_19385eb33238_7 e p
example : tests check_19385eb33238_7 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第八条（节选）　任何单位和个人都有保护林地的义务，
并列主体义务核对
-/
def check_ab302f4a14e9_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护林地"⟩
theorem rule_ab302f4a14e9_8 (e : Evidence) (p : Party) :
    review check_ab302f4a14e9_8 e p = .excepted ↔ named check_ab302f4a14e9_8 p ∧
      (e check_ab302f4a14e9_8).scope = .yes ∧ (e check_ab302f4a14e9_8).exception p = .yes :=
  exception_iff check_ab302f4a14e9_8 e p
example : tests check_ab302f4a14e9_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第三十五条（节选）　单位和个人都有保护水网工程的义务，
并列主体义务核对
-/
def check_c24229e3dc52_35 : Rule := ⟨"单位和个人都有", .unit, .duty, "保护水网工程"⟩
theorem rule_c24229e3dc52_35 (e : Evidence) (p : Party) :
    review check_c24229e3dc52_35 e p = .excepted ↔ named check_c24229e3dc52_35 p ∧
      (e check_c24229e3dc52_35).scope = .yes ∧ (e check_c24229e3dc52_35).exception p = .yes :=
  exception_iff check_c24229e3dc52_35 e p
example : tests check_c24229e3dc52_35 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第七条（节选）　任何单位和个人都有权对损害消费者合法权益的行为进行监督。
并列主体权利核对
-/
def check_e9cd50e8c94a_7 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "对损害消费者合法权益的行为进行监督"⟩
theorem rule_e9cd50e8c94a_7 (e : Evidence) (p : Party) :
    review check_e9cd50e8c94a_7 e p = .excepted ↔ named check_e9cd50e8c94a_7 p ∧
      (e check_e9cd50e8c94a_7).scope = .yes ∧ (e check_e9cd50e8c94a_7).exception p = .yes :=
  exception_iff check_e9cd50e8c94a_7 e p
example : tests check_e9cd50e8c94a_7 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第九条（节选）　任何单位和个人都有节约用水的义务，
并列主体义务核对
-/
def check_79cf5b887d7a_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "节约用水"⟩
theorem rule_79cf5b887d7a_9 (e : Evidence) (p : Party) :
    review check_79cf5b887d7a_9 e p = .excepted ↔ named check_79cf5b887d7a_9 p ∧
      (e check_79cf5b887d7a_9).scope = .yes ∧ (e check_79cf5b887d7a_9).exception p = .yes :=
  exception_iff check_79cf5b887d7a_9 e p
example : tests check_79cf5b887d7a_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第十一条（节选）　任何单位和个人都有保护高句丽王城、王陵及贵族墓葬的义务，
并列主体义务核对
-/
def check_37f9f0266aea_11 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护高句丽王城、王陵及贵族墓葬"⟩
theorem rule_37f9f0266aea_11 (e : Evidence) (p : Party) :
    review check_37f9f0266aea_11 e p = .excepted ↔ named check_37f9f0266aea_11 p ∧
      (e check_37f9f0266aea_11).scope = .yes ∧ (e check_37f9f0266aea_11).exception p = .yes :=
  exception_iff check_37f9f0266aea_11 e p
example : tests check_37f9f0266aea_11 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
