import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第六条（节选）　除《中华人民共和国自然保护区条例》和有关法律、行政法规规定或者国务院批准的人为活动外，自然保护区核心保护区内禁止人为活动。
禁止分支的明文例外
-/
def check_e8e069265bd5_6 : Rule :=
  ⟨"除《中华人民共和国自然保护区条例》和有关法律、行政法规规定或者国务院批准的人为活动外，自然保护区核心保护区内禁止人为活动。", "自然保护区核心保护区内禁止人为活动", "《中华人民共和国自然保护区条例》和有关法律、行政法规规定或者国务院批准的人为活动", .ban⟩
theorem rule_e8e069265bd5_6 (e : Evidence) :
    (review check_e8e069265bd5_6 e = .setAside ↔ e.generalCase check_e8e069265bd5_6.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_e8e069265bd5_6.exception = .yes) ∧
    (e.generalCase check_e8e069265bd5_6.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_e8e069265bd5_6.exception = .no → review check_e8e069265bd5_6 e = active check_e8e069265bd5_6 e) :=
  ⟨exception_iff check_e8e069265bd5_6 e, ordinary check_e8e069265bd5_6 e⟩
example : tests check_e8e069265bd5_6 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十二条（节选）　法律援助人员所属单位应当自安排或者收到指派之日起五日内与受援人或者其法定代理人、近亲属签订委托协议和授权委托书，但因受援人原因或者其他客观原因无法按时签订的除外。
义务分支的明文例外
-/
def check_35eb53f3edd1_22 : Rule :=
  ⟨"法律援助人员所属单位应当自安排或者收到指派之日起五日内与受援人或者其法定代理人、近亲属签订委托协议和授权委托书，但因受援人原因或者其他客观原因无法按时签订的除外。", "法律援助人员所属单位应当自安排或者收到指派之日起五日内与受援人或者其法定代理人、近亲属签订委托协议和授权委托书", "因受援人原因或者其他客观原因无法按时签订的", .duty⟩
theorem rule_35eb53f3edd1_22 (e : Evidence) :
    (review check_35eb53f3edd1_22 e = .setAside ↔ e.generalCase check_35eb53f3edd1_22.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_35eb53f3edd1_22.exception = .yes) ∧
    (e.generalCase check_35eb53f3edd1_22.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_35eb53f3edd1_22.exception = .no → review check_35eb53f3edd1_22 e = active check_35eb53f3edd1_22 e) :=
  ⟨exception_iff check_35eb53f3edd1_22 e, ordinary check_35eb53f3edd1_22 e⟩
example : tests check_35eb53f3edd1_22 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十条（节选）　禁止在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜，因教学、科研以及其他特殊需要饲养的除外。
禁止分支的明文例外
-/
def check_7927c0488fde_20 : Rule :=
  ⟨"禁止在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜，因教学、科研以及其他特殊需要饲养的除外。", "禁止在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜", "因教学、科研以及其他特殊需要饲养的", .ban⟩
theorem rule_7927c0488fde_20 (e : Evidence) :
    (review check_7927c0488fde_20 e = .setAside ↔ e.generalCase check_7927c0488fde_20.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_7927c0488fde_20.exception = .yes) ∧
    (e.generalCase check_7927c0488fde_20.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_7927c0488fde_20.exception = .no → review check_7927c0488fde_20 e = active check_7927c0488fde_20 e) :=
  ⟨exception_iff check_7927c0488fde_20 e, ordinary check_7927c0488fde_20 e⟩
example : tests check_7927c0488fde_20 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十三条（节选）　物业服务合同届满，物业服务企业决定不再续签物业服务合同的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。
义务分支的明文例外
-/
def check_165598f092ac_23 : Rule :=
  ⟨"物业服务合同届满，物业服务企业决定不再续签物业服务合同的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。", "物业服务合同届满，物业服务企业决定不再续签物业服务合同的，应当在合同期限届满前九十日书面通知业主或者业主委员会", "合同对通知期限另有约定的", .duty⟩
theorem rule_165598f092ac_23 (e : Evidence) :
    (review check_165598f092ac_23 e = .setAside ↔ e.generalCase check_165598f092ac_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_165598f092ac_23.exception = .yes) ∧
    (e.generalCase check_165598f092ac_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_165598f092ac_23.exception = .no → review check_165598f092ac_23 e = active check_165598f092ac_23 e) :=
  ⟨exception_iff check_165598f092ac_23 e, ordinary check_165598f092ac_23 e⟩
example : tests check_165598f092ac_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十八条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校以市场委托方式取得的科研项目经费，除委托合同有明确约定外，可以自主确定使用范围和分配方式。
选择分支的明文例外
-/
def check_898d4aa30c8c_58 : Rule :=
  ⟨"利用财政性资金设立的科学技术研究开发机构、高等学校以市场委托方式取得的科研项目经费，除委托合同有明确约定外，可以自主确定使用范围和分配方式。", "可以自主确定使用范围和分配方式", "委托合同有明确约定", .option⟩
theorem rule_898d4aa30c8c_58 (e : Evidence) :
    (review check_898d4aa30c8c_58 e = .setAside ↔ e.generalCase check_898d4aa30c8c_58.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_898d4aa30c8c_58.exception = .yes) ∧
    (e.generalCase check_898d4aa30c8c_58.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_898d4aa30c8c_58.exception = .no → review check_898d4aa30c8c_58 e = active check_898d4aa30c8c_58 e) :=
  ⟨exception_iff check_898d4aa30c8c_58 e, ordinary check_898d4aa30c8c_58 e⟩
example : tests check_898d4aa30c8c_58 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第十九条（节选）　除法律另有规定外，邮政企业及其从业人员不得向任何单位或者个人泄露用户使用邮政服务的信息以及其他信息。
禁止分支的明文例外
-/
def check_4014c059d9c5_19 : Rule :=
  ⟨"除法律另有规定外，邮政企业及其从业人员不得向任何单位或者个人泄露用户使用邮政服务的信息以及其他信息。", "邮政企业及其从业人员不得向任何单位或者个人泄露用户使用邮政服务的信息以及其他信息", "法律另有规定", .ban⟩
theorem rule_4014c059d9c5_19 (e : Evidence) :
    (review check_4014c059d9c5_19 e = .setAside ↔ e.generalCase check_4014c059d9c5_19.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_4014c059d9c5_19.exception = .yes) ∧
    (e.generalCase check_4014c059d9c5_19.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_4014c059d9c5_19.exception = .no → review check_4014c059d9c5_19 e = active check_4014c059d9c5_19 e) :=
  ⟨exception_iff check_4014c059d9c5_19 e, ordinary check_4014c059d9c5_19 e⟩
example : tests check_4014c059d9c5_19 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十二条（节选）　在邮件和快件的运输、传递以及处理过程中，除法律另有规定外，任何单位或者个人不得阻碍、检查、扣留。
禁止分支的明文例外
-/
def check_4014c059d9c5_32 : Rule :=
  ⟨"在邮件和快件的运输、传递以及处理过程中，除法律另有规定外，任何单位或者个人不得阻碍、检查、扣留。", "任何单位或者个人不得阻碍、检查、扣留", "法律另有规定", .ban⟩
theorem rule_4014c059d9c5_32 (e : Evidence) :
    (review check_4014c059d9c5_32 e = .setAside ↔ e.generalCase check_4014c059d9c5_32.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_4014c059d9c5_32.exception = .yes) ∧
    (e.generalCase check_4014c059d9c5_32.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_4014c059d9c5_32.exception = .no → review check_4014c059d9c5_32 e = active check_4014c059d9c5_32 e) :=
  ⟨exception_iff check_4014c059d9c5_32 e, ordinary check_4014c059d9c5_32 e⟩
example : tests check_4014c059d9c5_32 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
