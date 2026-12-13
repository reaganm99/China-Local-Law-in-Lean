import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第二十一条（节选）　中小学校、幼儿园教室应当配备空调、多媒体设备和符合国家、省有关标准的课桌椅、照明系统。
明确要求的主语或事项与履行记录
-/
def check_27540e950a77_21 : Rule :=
  ⟨"中小学校、幼儿园教室", .subject, "应当配备空调、多媒体设备和符合国家、省有关标准的课桌椅、照明系统"⟩
theorem rule_27540e950a77_21 (e : Evidence) :
    review check_27540e950a77_21 e = .supports ↔ e.scope check_27540e950a77_21.lead = .yes ∧
      e.subject check_27540e950a77_21.lead = .yes ∧ frameMatches check_27540e950a77_21 e = .yes ∧ e.excepted = .no ∧
      found check_27540e950a77_21 e true = true ∧ found check_27540e950a77_21 e false = false :=
  support_iff check_27540e950a77_21 e
example : tests check_27540e950a77_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
