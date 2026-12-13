import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三十八条（节选）　按照规划要求和相关标准建设的公共停车场、专用停车场，未经法定程序，任何单位和个人不得擅自停用或者改作他用。
单项禁止记录核对
-/
def check_709e18a77cb9_38 : Rule :=
  ⟨"按照规划要求和相关标准建设的公共停车场、专用停车场，未经法定程序，任何单位和个人", ["不得擅自停用或者改作他用"]⟩
theorem rule_709e18a77cb9_38 (e : Evidence) :
    (review check_709e18a77cb9_38 e = .noneOccurred ↔
      check_709e18a77cb9_38.prohibitions ≠ [] ∧ e.scope check_709e18a77cb9_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_709e18a77cb9_38.prohibitions, e.occurred s = .no) ∧
    (review check_709e18a77cb9_38 e = .prohibitedSeen ↔
      check_709e18a77cb9_38.prohibitions ≠ [] ∧ e.scope check_709e18a77cb9_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_709e18a77cb9_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_709e18a77cb9_38 e
example : tests check_709e18a77cb9_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第五十五条（节选）　在历史文化街区保护规划确定的非建设地带，不得进行除绿化、道路以及市政基础设施外的建设活动。
单项禁止记录核对
-/
def check_01de1bcc0d36_55 : Rule :=
  ⟨"在历史文化街区保护规划确定的非建设地带，", ["不得进行除绿化、道路以及市政基础设施外的建设活动"]⟩
theorem rule_01de1bcc0d36_55 (e : Evidence) :
    (review check_01de1bcc0d36_55 e = .noneOccurred ↔
      check_01de1bcc0d36_55.prohibitions ≠ [] ∧ e.scope check_01de1bcc0d36_55.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_01de1bcc0d36_55.prohibitions, e.occurred s = .no) ∧
    (review check_01de1bcc0d36_55 e = .prohibitedSeen ↔
      check_01de1bcc0d36_55.prohibitions ≠ [] ∧ e.scope check_01de1bcc0d36_55.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_01de1bcc0d36_55.prohibitions, e.occurred s = .yes) :=
  outcomes check_01de1bcc0d36_55 e
example : tests check_01de1bcc0d36_55 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第十三条（节选）　城市居民生活用水严禁实行包费制。
单项禁止记录核对
-/
def check_4d2331ec7b76_13 : Rule :=
  ⟨"城市居民生活用水", ["严禁实行包费制"]⟩
theorem rule_4d2331ec7b76_13 (e : Evidence) :
    (review check_4d2331ec7b76_13 e = .noneOccurred ↔
      check_4d2331ec7b76_13.prohibitions ≠ [] ∧ e.scope check_4d2331ec7b76_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4d2331ec7b76_13.prohibitions, e.occurred s = .no) ∧
    (review check_4d2331ec7b76_13 e = .prohibitedSeen ↔
      check_4d2331ec7b76_13.prohibitions ≠ [] ∧ e.scope check_4d2331ec7b76_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4d2331ec7b76_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_4d2331ec7b76_13 e
example : tests check_4d2331ec7b76_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第三十七条（节选）　保护历史城区内重要的景观视廊和道路对景，控制视廊两侧建筑高度，对景视线内不得出现障碍。
单项禁止记录核对
-/
def check_f8e0212388ad_37 : Rule :=
  ⟨"保护历史城区内重要的景观视廊和道路对景，控制视廊两侧建筑高度，对景视线内", ["不得出现障碍"]⟩
theorem rule_f8e0212388ad_37 (e : Evidence) :
    (review check_f8e0212388ad_37 e = .noneOccurred ↔
      check_f8e0212388ad_37.prohibitions ≠ [] ∧ e.scope check_f8e0212388ad_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f8e0212388ad_37.prohibitions, e.occurred s = .no) ∧
    (review check_f8e0212388ad_37 e = .prohibitedSeen ↔
      check_f8e0212388ad_37.prohibitions ≠ [] ∧ e.scope check_f8e0212388ad_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f8e0212388ad_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_f8e0212388ad_37 e
example : tests check_f8e0212388ad_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第十九条（节选）　各类学校的女毕业生，依法享有与男毕业生平等的就业机会和权利，任何单位和个人不得歧视。
单项禁止记录核对
-/
def check_aecad8dee743_19 : Rule :=
  ⟨"各类学校的女毕业生，依法享有与男毕业生平等的就业机会和权利，任何单位和个人", ["不得歧视"]⟩
theorem rule_aecad8dee743_19 (e : Evidence) :
    (review check_aecad8dee743_19 e = .noneOccurred ↔
      check_aecad8dee743_19.prohibitions ≠ [] ∧ e.scope check_aecad8dee743_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aecad8dee743_19.prohibitions, e.occurred s = .no) ∧
    (review check_aecad8dee743_19 e = .prohibitedSeen ↔
      check_aecad8dee743_19.prohibitions ≠ [] ∧ e.scope check_aecad8dee743_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aecad8dee743_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_aecad8dee743_19 e
example : tests check_aecad8dee743_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第三十二条（节选）　赡养义务人不得因妇女婚姻关系的变化，拒绝履行赡养义务。
单项禁止记录核对
-/
def check_aecad8dee743_32 : Rule :=
  ⟨"赡养义务人", ["不得因妇女婚姻关系的变化，拒绝履行赡养义务"]⟩
theorem rule_aecad8dee743_32 (e : Evidence) :
    (review check_aecad8dee743_32 e = .noneOccurred ↔
      check_aecad8dee743_32.prohibitions ≠ [] ∧ e.scope check_aecad8dee743_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aecad8dee743_32.prohibitions, e.occurred s = .no) ∧
    (review check_aecad8dee743_32 e = .prohibitedSeen ↔
      check_aecad8dee743_32.prohibitions ≠ [] ∧ e.scope check_aecad8dee743_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aecad8dee743_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_aecad8dee743_32 e
example : tests check_aecad8dee743_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第三十三条（节选）　夫妻一方不得非法限制或者剥夺他方的居住权。
单项禁止记录核对
-/
def check_aecad8dee743_33 : Rule :=
  ⟨"夫妻一方", ["不得非法限制或者剥夺他方的居住权"]⟩
theorem rule_aecad8dee743_33 (e : Evidence) :
    (review check_aecad8dee743_33 e = .noneOccurred ↔
      check_aecad8dee743_33.prohibitions ≠ [] ∧ e.scope check_aecad8dee743_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aecad8dee743_33.prohibitions, e.occurred s = .no) ∧
    (review check_aecad8dee743_33 e = .prohibitedSeen ↔
      check_aecad8dee743_33.prohibitions ≠ [] ∧ e.scope check_aecad8dee743_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aecad8dee743_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_aecad8dee743_33 e
example : tests check_aecad8dee743_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第三十六条（节选）　婚姻关系依法解除后，男方不得以任何理由和形式侵犯女方的人身权利和财产权利，不得干扰女方的正常生活。
并列禁止记录核对
-/
def check_aecad8dee743_36 : Rule :=
  ⟨"婚姻关系依法解除后，男方", ["不得以任何理由和形式侵犯女方的人身权利和财产权利", "不得干扰女方的正常生活"]⟩
theorem rule_aecad8dee743_36 (e : Evidence) :
    (review check_aecad8dee743_36 e = .noneOccurred ↔
      check_aecad8dee743_36.prohibitions ≠ [] ∧ e.scope check_aecad8dee743_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aecad8dee743_36.prohibitions, e.occurred s = .no) ∧
    (review check_aecad8dee743_36 e = .prohibitedSeen ↔
      check_aecad8dee743_36.prohibitions ≠ [] ∧ e.scope check_aecad8dee743_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aecad8dee743_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_aecad8dee743_36 e
example : tests check_aecad8dee743_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第十六条（节选）　成年子女或者其他亲属不得以无业或者其他理由,强行索取、克扣老年人的财物。
单项禁止记录核对
-/
def check_18ac2ae92b39_16 : Rule :=
  ⟨"成年子女或者其他亲属", ["不得以无业或者其他理由,强行索取、克扣老年人的财物"]⟩
theorem rule_18ac2ae92b39_16 (e : Evidence) :
    (review check_18ac2ae92b39_16 e = .noneOccurred ↔
      check_18ac2ae92b39_16.prohibitions ≠ [] ∧ e.scope check_18ac2ae92b39_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_18ac2ae92b39_16.prohibitions, e.occurred s = .no) ∧
    (review check_18ac2ae92b39_16 e = .prohibitedSeen ↔
      check_18ac2ae92b39_16.prohibitions ≠ [] ∧ e.scope check_18ac2ae92b39_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_18ac2ae92b39_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_18ac2ae92b39_16 e
example : tests check_18ac2ae92b39_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第二十四条（节选）　海岸带范围内，禁止采挖砂石、砾石、海砂。
单项禁止记录核对
-/
def check_c4af96de9cfd_24 : Rule :=
  ⟨"海岸带范围内，", ["禁止采挖砂石、砾石、海砂"]⟩
theorem rule_c4af96de9cfd_24 (e : Evidence) :
    (review check_c4af96de9cfd_24 e = .noneOccurred ↔
      check_c4af96de9cfd_24.prohibitions ≠ [] ∧ e.scope check_c4af96de9cfd_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c4af96de9cfd_24.prohibitions, e.occurred s = .no) ∧
    (review check_c4af96de9cfd_24 e = .prohibitedSeen ↔
      check_c4af96de9cfd_24.prohibitions ≠ [] ∧ e.scope check_c4af96de9cfd_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c4af96de9cfd_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_c4af96de9cfd_24 e
example : tests check_c4af96de9cfd_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第二十条（节选）　中山路、太平路、沂水路、香港中路、闽江路、东海中路和江西路以南的山东路、徐州路、南京路段，非经市人民政府批准，不得举行集会、游行、示威。
单项禁止记录核对
-/
def check_17611a428358_20 : Rule :=
  ⟨"中山路、太平路、沂水路、香港中路、闽江路、东海中路和江西路以南的山东路、徐州路、南京路段，非经市人民政府批准，", ["不得举行集会、游行、示威"]⟩
theorem rule_17611a428358_20 (e : Evidence) :
    (review check_17611a428358_20 e = .noneOccurred ↔
      check_17611a428358_20.prohibitions ≠ [] ∧ e.scope check_17611a428358_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_17611a428358_20.prohibitions, e.occurred s = .no) ∧
    (review check_17611a428358_20 e = .prohibitedSeen ↔
      check_17611a428358_20.prohibitions ≠ [] ∧ e.scope check_17611a428358_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_17611a428358_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_17611a428358_20 e
example : tests check_17611a428358_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
