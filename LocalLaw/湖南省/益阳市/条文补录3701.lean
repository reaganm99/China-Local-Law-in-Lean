import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第三十二条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_239aa8b2b51d_32 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_239aa8b2b51d_32 (e : Evidence) :
    favorable (review check_239aa8b2b51d_32 e) ↔ supported check_239aa8b2b51d_32 e :=
  review_iff check_239aa8b2b51d_32 e
example : tests check_239aa8b2b51d_32 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第五十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中，市人民代表大会常务委员会或者其授权的主任会议可以根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改。
期间授权分支核对
-/
def check_239aa8b2b51d_51 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中", .during, "市人民代表大会常务委员会或者其授权的主任会议", .permission, "根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改"⟩
theorem rule_239aa8b2b51d_51 (e : Evidence) :
    favorable (review check_239aa8b2b51d_51 e) ↔ supported check_239aa8b2b51d_51 e :=
  review_iff check_239aa8b2b51d_51 e
example : tests check_239aa8b2b51d_51 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第八条（节选）　文物保护单位保护范围内原有的建筑物、构筑物和其他设施，不符合文物保护要求的，应当依法予以改建或者搬迁。
条件履责分支核对
-/
def check_7b9782f5cf34_8 : Rule := ⟨"文物保护单位保护范围内原有的建筑物、构筑物和其他设施，不符合文物保护要求的", .caseFact, "", .duty, "依法予以改建或者搬迁"⟩
theorem rule_7b9782f5cf34_8 (e : Evidence) :
    favorable (review check_7b9782f5cf34_8 e) ↔ supported check_7b9782f5cf34_8 e :=
  review_iff check_7b9782f5cf34_8 e
example : tests check_7b9782f5cf34_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第十条（节选）　非国有不可移动文物有损毁危险，所有人不具备修缮能力的，当地人民政府应当给予帮助。
条件履责分支核对
-/
def check_7b9782f5cf34_10 : Rule := ⟨"非国有不可移动文物有损毁危险，所有人不具备修缮能力的", .caseFact, "当地人民政府", .duty, "给予帮助"⟩
theorem rule_7b9782f5cf34_10 (e : Evidence) :
    favorable (review check_7b9782f5cf34_10 e) ↔ supported check_7b9782f5cf34_10 e :=
  review_iff check_7b9782f5cf34_10 e
example : tests check_7b9782f5cf34_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
