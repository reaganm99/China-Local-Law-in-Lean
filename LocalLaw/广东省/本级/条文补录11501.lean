import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第二十三条（节选）　发明或者实用新型专利权被授予后，除法律法规另有规定的以外，任何单位和个人未经专利权人许可，不得为生产经营目的以相同或者具有等同技术特征的技术方案实施其专利。
禁止分支的明文例外
-/
def check_507b1c70ffe5_23 : Rule :=
  ⟨"发明或者实用新型专利权被授予后，除法律法规另有规定的以外，任何单位和个人未经专利权人许可，不得为生产经营目的以相同或者具有等同技术特征的技术方案实施其专利。", "任何单位和个人未经专利权人许可，不得为生产经营目的以相同或者具有等同技术特征的技术方案实施其专利", "法律法规另有规定的以", .ban⟩
theorem rule_507b1c70ffe5_23 (e : Evidence) :
    (review check_507b1c70ffe5_23 e = .setAside ↔ e.generalCase check_507b1c70ffe5_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_507b1c70ffe5_23.exception = .yes) ∧
    (e.generalCase check_507b1c70ffe5_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_507b1c70ffe5_23.exception = .no → review check_507b1c70ffe5_23 e = active check_507b1c70ffe5_23 e) :=
  ⟨exception_iff check_507b1c70ffe5_23 e, ordinary check_507b1c70ffe5_23 e⟩
example : tests check_507b1c70ffe5_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第二十四条（节选）　外观设计专利权被授予后，除法律法规另有规定的以外，任何单位和个人未经专利权人许可，不得为生产经营目的以相同或者近似的外观设计实施其专利。
禁止分支的明文例外
-/
def check_507b1c70ffe5_24 : Rule :=
  ⟨"外观设计专利权被授予后，除法律法规另有规定的以外，任何单位和个人未经专利权人许可，不得为生产经营目的以相同或者近似的外观设计实施其专利。", "任何单位和个人未经专利权人许可，不得为生产经营目的以相同或者近似的外观设计实施其专利", "法律法规另有规定的以", .ban⟩
theorem rule_507b1c70ffe5_24 (e : Evidence) :
    (review check_507b1c70ffe5_24 e = .setAside ↔ e.generalCase check_507b1c70ffe5_24.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_507b1c70ffe5_24.exception = .yes) ∧
    (e.generalCase check_507b1c70ffe5_24.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_507b1c70ffe5_24.exception = .no → review check_507b1c70ffe5_24 e = active check_507b1c70ffe5_24 e) :=
  ⟨exception_iff check_507b1c70ffe5_24 e, ordinary check_507b1c70ffe5_24 e⟩
example : tests check_507b1c70ffe5_24 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十一条（节选）　人大常委会讨论、决定重大事项，对社会关注度高的重大事项，应当公开相关信息，进行解释说明，根据需要公开征求意见，但涉及国家秘密、商业秘密和个人隐私的事项除外。
义务分支的明文例外
-/
def check_5feec32a7dcd_11 : Rule :=
  ⟨"人大常委会讨论、决定重大事项，对社会关注度高的重大事项，应当公开相关信息，进行解释说明，根据需要公开征求意见，但涉及国家秘密、商业秘密和个人隐私的事项除外。", "人大常委会讨论、决定重大事项，对社会关注度高的重大事项，应当公开相关信息，进行解释说明，根据需要公开征求意见", "涉及国家秘密、商业秘密和个人隐私的事项", .duty⟩
theorem rule_5feec32a7dcd_11 (e : Evidence) :
    (review check_5feec32a7dcd_11 e = .setAside ↔ e.generalCase check_5feec32a7dcd_11.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_5feec32a7dcd_11.exception = .yes) ∧
    (e.generalCase check_5feec32a7dcd_11.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_5feec32a7dcd_11.exception = .no → review check_5feec32a7dcd_11 e = active check_5feec32a7dcd_11 e) :=
  ⟨exception_iff check_5feec32a7dcd_11 e, ordinary check_5feec32a7dcd_11 e⟩
example : tests check_5feec32a7dcd_11 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第三十八条（节选）　在林权争议调解中，当事人一方或者第三人为达成协议或者和解，作出妥协而认可的事实、方案和建议，不得在后续的处理、复议、诉讼程序中作为对其不利的证据，法律另有规定或者当事人均同意的除外。
禁止分支的明文例外
-/
def check_49b213a3db02_38 : Rule :=
  ⟨"在林权争议调解中，当事人一方或者第三人为达成协议或者和解，作出妥协而认可的事实、方案和建议，不得在后续的处理、复议、诉讼程序中作为对其不利的证据，法律另有规定或者当事人均同意的除外。", "在林权争议调解中，当事人一方或者第三人为达成协议或者和解，作出妥协而认可的事实、方案和建议，不得在后续的处理、复议、诉讼程序中作为对其不利的证据", "法律另有规定或者当事人均同意的", .ban⟩
theorem rule_49b213a3db02_38 (e : Evidence) :
    (review check_49b213a3db02_38 e = .setAside ↔ e.generalCase check_49b213a3db02_38.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_49b213a3db02_38.exception = .yes) ∧
    (e.generalCase check_49b213a3db02_38.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_49b213a3db02_38.exception = .no → review check_49b213a3db02_38 e = active check_49b213a3db02_38 e) :=
  ⟨exception_iff check_49b213a3db02_38 e, ordinary check_49b213a3db02_38 e⟩
example : tests check_49b213a3db02_38 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第二十三条（节选）　除因教学、科研以及其他特殊需要饲养的外，城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽。
禁止分支的明文例外
-/
def check_27e71cb82a11_23 : Rule :=
  ⟨"除因教学、科研以及其他特殊需要饲养的外，城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽。", "城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊需要饲养的", .ban⟩
theorem rule_27e71cb82a11_23 (e : Evidence) :
    (review check_27e71cb82a11_23 e = .setAside ↔ e.generalCase check_27e71cb82a11_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_27e71cb82a11_23.exception = .yes) ∧
    (e.generalCase check_27e71cb82a11_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_27e71cb82a11_23.exception = .no → review check_27e71cb82a11_23 e = active check_27e71cb82a11_23 e) :=
  ⟨exception_iff check_27e71cb82a11_23 e, ordinary check_27e71cb82a11_23 e⟩
example : tests check_27e71cb82a11_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第五十条（节选）　除本条例第四十条规定的补贴之外，有条件的地方人民政府可以给予见习基地一定的补贴。
选择分支的明文例外
-/
def check_ba9d2c273243_50 : Rule :=
  ⟨"除本条例第四十条规定的补贴之外，有条件的地方人民政府可以给予见习基地一定的补贴。", "有条件的地方人民政府可以给予见习基地一定的补贴", "本条例第四十条规定的补贴之", .option⟩
theorem rule_ba9d2c273243_50 (e : Evidence) :
    (review check_ba9d2c273243_50 e = .setAside ↔ e.generalCase check_ba9d2c273243_50.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_ba9d2c273243_50.exception = .yes) ∧
    (e.generalCase check_ba9d2c273243_50.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_ba9d2c273243_50.exception = .no → review check_ba9d2c273243_50 e = active check_ba9d2c273243_50 e) :=
  ⟨exception_iff check_ba9d2c273243_50 e, ordinary check_ba9d2c273243_50 e⟩
example : tests check_ba9d2c273243_50 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
