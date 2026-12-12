import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第三十八条（节选）　拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_1a654801c6bd_38 : Rule := ⟨"拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_1a654801c6bd_38 (e : Evidence) :
    favorable (review check_1a654801c6bd_38 e) ↔ supported check_1a654801c6bd_38 e :=
  review_iff check_1a654801c6bd_38 e
example : tests check_1a654801c6bd_38 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第五十四条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_1a654801c6bd_54 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会提出修改和废止的意见、建议"⟩
theorem rule_1a654801c6bd_54 (e : Evidence) :
    favorable (review check_1a654801c6bd_54 e) ↔ supported check_1a654801c6bd_54 e :=
  review_iff check_1a654801c6bd_54 e
example : tests check_1a654801c6bd_54 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第四十一条（节选）　老年人的子女和其他依法负有赡养、扶养义务的人，拒绝履行赡养、扶养义务的，村（居）民委员会或者赡养人、扶养人所在单位应当给予批评教育，并督促其履行。
条件履责分支核对
-/
def check_0f1d40b64078_41 : Rule := ⟨"老年人的子女和其他依法负有赡养、扶养义务的人，拒绝履行赡养、扶养义务的", .caseFact, "村（居）民委员会或者赡养人、扶养人所在单位", .duty, "给予批评教育，并督促其履行"⟩
theorem rule_0f1d40b64078_41 (e : Evidence) :
    favorable (review check_0f1d40b64078_41 e) ↔ supported check_0f1d40b64078_41 e :=
  review_iff check_0f1d40b64078_41 e
example : tests check_0f1d40b64078_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第二十九条（节选）　船舶在航行或者开展作业活动时，应当保持消声器正常工作，按照规定使用声响装置，并符合环境噪声污染防治有关要求。
当时履责分支核对
-/
def check_52f1fd04151d_29 : Rule := ⟨"船舶在航行或者开展作业活动时", .atEvent, "", .duty, "保持消声器正常工作，按照规定使用声响装置，并符合环境噪声污染防治有关要求"⟩
theorem rule_52f1fd04151d_29 (e : Evidence) :
    favorable (review check_52f1fd04151d_29 e) ↔ supported check_52f1fd04151d_29 e :=
  review_iff check_52f1fd04151d_29 e
example : tests check_52f1fd04151d_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第十二条（节选）　公共建筑、商业街区、大（中）型建筑、居住区未配套建设停车场或者配套建设的停车场未达到标准，客观条件允许的，应当按照规定增建或者改建。
条件履责分支核对
-/
def check_613df14624c2_12 : Rule := ⟨"公共建筑、商业街区、大（中）型建筑、居住区未配套建设停车场或者配套建设的停车场未达到标准，客观条件允许的", .caseFact, "", .duty, "按照规定增建或者改建"⟩
theorem rule_613df14624c2_12 (e : Evidence) :
    favorable (review check_613df14624c2_12 e) ↔ supported check_613df14624c2_12 e :=
  review_iff check_613df14624c2_12 e
example : tests check_613df14624c2_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第二十六条（节选）　在市容和环境卫生责任区内随意停放非机动车的，市容和环境卫生责任区责任人应当予以劝阻，引导停放至非机动车停放泊位；
条件履责分支核对
-/
def check_613df14624c2_26 : Rule := ⟨"在市容和环境卫生责任区内随意停放非机动车的", .caseFact, "市容和环境卫生责任区责任人", .duty, "予以劝阻，引导停放至非机动车停放泊位"⟩
theorem rule_613df14624c2_26 (e : Evidence) :
    favorable (review check_613df14624c2_26 e) ↔ supported check_613df14624c2_26 e :=
  review_iff check_613df14624c2_26 e
example : tests check_613df14624c2_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第三十七条（节选）　人民调解员在调解过程中，发现当事人可能存在恶意串通，损害国家利益、公共利益或者第三人合法权益的，应当终止调解，并且如实记载调解终止理由。
条件履责分支核对
-/
def check_eaa655a05615_37 : Rule := ⟨"人民调解员在调解过程中，发现当事人可能存在恶意串通，损害国家利益、公共利益或者第三人合法权益的", .caseFact, "", .duty, "终止调解，并且如实记载调解终止理由"⟩
theorem rule_eaa655a05615_37 (e : Evidence) :
    favorable (review check_eaa655a05615_37 e) ↔ supported check_eaa655a05615_37 e :=
  review_iff check_eaa655a05615_37 e
example : tests check_eaa655a05615_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
