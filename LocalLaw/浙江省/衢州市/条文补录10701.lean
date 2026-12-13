import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第十七条（节选）　市、县（市、区）人大常委会和乡（镇）人大主席团、人大街道工委应当依托人大代表联络站，围绕人民群众普遍关注的问题、年度重点监督项目等组织人大代表开展视察、专项调研、执法检查等活动。
主语或事项与履行记录
-/
def check_599152f2ac93_17 : Rule :=
  ⟨"市、县（市、区）人大常委会和乡（镇）人大主席团、人大街道工委", .subject, "应当依托人大代表联络站，围绕人民群众普遍关注的问题、年度重点监督项目等组织人大代表开展视察、专项调研、执法检查等活动"⟩
theorem rule_599152f2ac93_17 (e : Evidence) :
    review check_599152f2ac93_17 e = .supports ↔ e.scope check_599152f2ac93_17.lead = .yes ∧
      e.subject check_599152f2ac93_17.lead = .yes ∧ frameMatches check_599152f2ac93_17 e = .yes ∧ e.excepted = .no ∧
      found check_599152f2ac93_17 e true = true ∧ found check_599152f2ac93_17 e false = false :=
  support_iff check_599152f2ac93_17 e
example : tests check_599152f2ac93_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第十八条（节选）　乡（镇）人大主席团、人大街道工委应当依托人大代表联络站，组织人大代表参与城乡网格化服务工作，密切同网格内人民群众的联系，及时了解社情民意。
主语或事项与履行记录
-/
def check_599152f2ac93_18 : Rule :=
  ⟨"乡（镇）人大主席团、人大街道工委", .subject, "应当依托人大代表联络站，组织人大代表参与城乡网格化服务工作，密切同网格内人民群众的联系，及时了解社情民意"⟩
theorem rule_599152f2ac93_18 (e : Evidence) :
    review check_599152f2ac93_18 e = .supports ↔ e.scope check_599152f2ac93_18.lead = .yes ∧
      e.subject check_599152f2ac93_18.lead = .yes ∧ frameMatches check_599152f2ac93_18 e = .yes ∧ e.excepted = .no ∧
      found check_599152f2ac93_18 e true = true ∧ found check_599152f2ac93_18 e false = false :=
  support_iff check_599152f2ac93_18 e
example : tests check_599152f2ac93_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第九条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_d830d133f043_9 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量"⟩
theorem rule_d830d133f043_9 (e : Evidence) :
    review check_d830d133f043_9 e = .supports ↔ e.scope check_d830d133f043_9.lead = .yes ∧
      e.subject check_d830d133f043_9.lead = .yes ∧ frameMatches check_d830d133f043_9 e = .yes ∧ e.excepted = .no ∧
      found check_d830d133f043_9 e true = true ∧ found check_d830d133f043_9 e false = false :=
  support_iff check_d830d133f043_9 e
example : tests check_d830d133f043_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第四十六条（节选）　常务委员会公告及其颁布的地方性法规，应当在衢州市人民代表大会常务委员会公报和衢州人大网以及《衢州日报》上全文刊载。
主语或事项与履行记录
-/
def check_d830d133f043_46 : Rule :=
  ⟨"常务委员会公告及其颁布的地方性法规，", .subject, "应当在衢州市人民代表大会常务委员会公报和衢州人大网以及《衢州日报》上全文刊载"⟩
theorem rule_d830d133f043_46 (e : Evidence) :
    review check_d830d133f043_46 e = .supports ↔ e.scope check_d830d133f043_46.lead = .yes ∧
      e.subject check_d830d133f043_46.lead = .yes ∧ frameMatches check_d830d133f043_46 e = .yes ∧ e.excepted = .no ∧
      found check_d830d133f043_46 e true = true ∧ found check_d830d133f043_46 e false = false :=
  support_iff check_d830d133f043_46 e
example : tests check_d830d133f043_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第二十一条（节选）　历史文化街区应当注重整体保护，体现当地历史文化，尊重原住居民生活形态和传统习惯，保持和延续其传统格局、街巷肌理、空间尺度、历史风貌，保护与之相联系的建筑物、构筑物等物质形态和环境要素。
主语或事项与履行记录
-/
def check_4b0f51f78fb4_21 : Rule :=
  ⟨"历史文化街区", .subject, "应当注重整体保护，体现当地历史文化，尊重原住居民生活形态和传统习惯，保持和延续其传统格局、街巷肌理、空间尺度、历史风貌，保护与之相联系的建筑物、构筑物等物质形态和环境要素"⟩
theorem rule_4b0f51f78fb4_21 (e : Evidence) :
    review check_4b0f51f78fb4_21 e = .supports ↔ e.scope check_4b0f51f78fb4_21.lead = .yes ∧
      e.subject check_4b0f51f78fb4_21.lead = .yes ∧ frameMatches check_4b0f51f78fb4_21 e = .yes ∧ e.excepted = .no ∧
      found check_4b0f51f78fb4_21 e true = true ∧ found check_4b0f51f78fb4_21 e false = false :=
  support_iff check_4b0f51f78fb4_21 e
example : tests check_4b0f51f78fb4_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第七条（节选）　居（村）民委员会、业主委员会、物业服务人应当在社区、村党组织的领导下，建立健全物业管理协调联动机制，推动构建和谐物业管理。
主语或事项与履行记录
-/
def check_40bd46e35bce_7 : Rule :=
  ⟨"居（村）民委员会、业主委员会、物业服务人", .subject, "应当在社区、村党组织的领导下，建立健全物业管理协调联动机制，推动构建和谐物业管理"⟩
theorem rule_40bd46e35bce_7 (e : Evidence) :
    review check_40bd46e35bce_7 e = .supports ↔ e.scope check_40bd46e35bce_7.lead = .yes ∧
      e.subject check_40bd46e35bce_7.lead = .yes ∧ frameMatches check_40bd46e35bce_7 e = .yes ∧ e.excepted = .no ∧
      found check_40bd46e35bce_7 e true = true ∧ found check_40bd46e35bce_7 e false = false :=
  support_iff check_40bd46e35bce_7 e
example : tests check_40bd46e35bce_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第十七条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会应当发扬全过程人民民主，总结、推广基层民主实践经验，完善城乡社区议事协商、村务监督等机制，引导和鼓励村（居）民参与民主协商，加强沟通，解决意见分歧。
主语或事项与履行记录
-/
def check_f84fb5fab109_17 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", .subject, "应当发扬全过程人民民主，总结、推广基层民主实践经验，完善城乡社区议事协商、村务监督等机制，引导和鼓励村（居）民参与民主协商，加强沟通，解决意见分歧"⟩
theorem rule_f84fb5fab109_17 (e : Evidence) :
    review check_f84fb5fab109_17 e = .supports ↔ e.scope check_f84fb5fab109_17.lead = .yes ∧
      e.subject check_f84fb5fab109_17.lead = .yes ∧ frameMatches check_f84fb5fab109_17 e = .yes ∧ e.excepted = .no ∧
      found check_f84fb5fab109_17 e true = true ∧ found check_f84fb5fab109_17 e false = false :=
  support_iff check_f84fb5fab109_17 e
example : tests check_f84fb5fab109_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
