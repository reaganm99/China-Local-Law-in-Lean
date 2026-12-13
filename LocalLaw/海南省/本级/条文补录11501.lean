import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第二十二条（节选）　从事农作物种子生产经营的单位和个人，除法律法规另有规定外，应当依法取得种子生产经营许可证。
义务分支的明文例外
-/
def check_d9e6a14006ed_22 : Rule :=
  ⟨"从事农作物种子生产经营的单位和个人，除法律法规另有规定外，应当依法取得种子生产经营许可证。", "应当依法取得种子生产经营许可证", "法律法规另有规定", .duty⟩
theorem rule_d9e6a14006ed_22 (e : Evidence) :
    (review check_d9e6a14006ed_22 e = .setAside ↔ e.generalCase check_d9e6a14006ed_22.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d9e6a14006ed_22.exception = .yes) ∧
    (e.generalCase check_d9e6a14006ed_22.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d9e6a14006ed_22.exception = .no → review check_d9e6a14006ed_22 e = active check_d9e6a14006ed_22 e) :=
  ⟨exception_iff check_d9e6a14006ed_22 e, ordinary check_d9e6a14006ed_22 e⟩
example : tests check_d9e6a14006ed_22 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第二十一条（节选）　从事林木种子生产经营的单位和个人，除法律法规另有规定外，应当依法取得林木种子生产经营许可证，按照林木种子生产经营许可证载明的事项从事生产经营活动。
义务分支的明文例外
-/
def check_b74b4ce88ee8_21 : Rule :=
  ⟨"从事林木种子生产经营的单位和个人，除法律法规另有规定外，应当依法取得林木种子生产经营许可证，按照林木种子生产经营许可证载明的事项从事生产经营活动。", "应当依法取得林木种子生产经营许可证，按照林木种子生产经营许可证载明的事项从事生产经营活动", "法律法规另有规定", .duty⟩
theorem rule_b74b4ce88ee8_21 (e : Evidence) :
    (review check_b74b4ce88ee8_21 e = .setAside ↔ e.generalCase check_b74b4ce88ee8_21.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_b74b4ce88ee8_21.exception = .yes) ∧
    (e.generalCase check_b74b4ce88ee8_21.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_b74b4ce88ee8_21.exception = .no → review check_b74b4ce88ee8_21 e = active check_b74b4ce88ee8_21 e) :=
  ⟨exception_iff check_b74b4ce88ee8_21 e, ordinary check_b74b4ce88ee8_21 e⟩
example : tests check_b74b4ce88ee8_21 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二十七条（节选）　与海南自由贸易港船员用人单位签订劳动合同的境外船员的社会保险，应当按照法律法规和海南自由贸易港有关规定办理，船员所在国（地区）与我国签订社会保险双边或者多边协议的除外。
义务分支的明文例外
-/
def check_b4a055744cc3_27 : Rule :=
  ⟨"与海南自由贸易港船员用人单位签订劳动合同的境外船员的社会保险，应当按照法律法规和海南自由贸易港有关规定办理，船员所在国（地区）与我国签订社会保险双边或者多边协议的除外。", "与海南自由贸易港船员用人单位签订劳动合同的境外船员的社会保险，应当按照法律法规和海南自由贸易港有关规定办理", "船员所在国（地区）与我国签订社会保险双边或者多边协议的", .duty⟩
theorem rule_b4a055744cc3_27 (e : Evidence) :
    (review check_b4a055744cc3_27 e = .setAside ↔ e.generalCase check_b4a055744cc3_27.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_b4a055744cc3_27.exception = .yes) ∧
    (e.generalCase check_b4a055744cc3_27.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_b4a055744cc3_27.exception = .no → review check_b4a055744cc3_27 e = active check_b4a055744cc3_27 e) :=
  ⟨exception_iff check_b4a055744cc3_27 e, ordinary check_b4a055744cc3_27 e⟩
example : tests check_b4a055744cc3_27 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
