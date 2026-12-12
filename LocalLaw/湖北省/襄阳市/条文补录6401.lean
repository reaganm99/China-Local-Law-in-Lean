import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第十九条（节选）　鼓励和支持运用互联网、大数据等信息技术，推动古山寨展示利用方式融合创新。
两项政策用词核对
-/
def check_16098b8f2cf0_19 : Rule :=
  ⟨"", "运用互联网、大数据等信息技术，推动古山寨展示利用方式融合创新", .encourage, (some .support)⟩
theorem rule_16098b8f2cf0_19 (e : Evidence) (t : Term) :
    review check_16098b8f2cf0_19 e t = .stated ↔
    e.applies check_16098b8f2cf0_19 = .yes ∧ e.matchesTopic check_16098b8f2cf0_19 = .yes ∧
    (t = check_16098b8f2cf0_19.main ∨ check_16098b8f2cf0_19.paired = some t) :=
  stated_iff check_16098b8f2cf0_19 e t
example : tests check_16098b8f2cf0_19 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第三十条（节选）　鼓励单位和个人通过公益捐赠、志愿服务等方式，参与生活垃圾治理的宣传、引导、示范、监督等活动。
单项政策用词核对
-/
def check_c79171b821f6_30 : Rule :=
  ⟨"", "单位和个人通过公益捐赠、志愿服务等方式，参与生活垃圾治理的宣传、引导、示范、监督等活动", .encourage, none⟩
theorem rule_c79171b821f6_30 (e : Evidence) (t : Term) :
    review check_c79171b821f6_30 e t = .stated ↔
    e.applies check_c79171b821f6_30 = .yes ∧ e.matchesTopic check_c79171b821f6_30 = .yes ∧
    (t = check_c79171b821f6_30.main ∨ check_c79171b821f6_30.paired = some t) :=
  stated_iff check_c79171b821f6_30 e t
example : tests check_c79171b821f6_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
