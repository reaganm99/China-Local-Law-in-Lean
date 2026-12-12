import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第十六条（节选）　市人民代表大会选举产生的省人民代表大会代表在任期内因故出缺时，在市人民代表大会闭会期间，可以由常务委员会补选。
期间授权分支核对
-/
def check_f389d2a4726d_16 : Rule := ⟨"市人民代表大会选举产生的省人民代表大会代表在任期内因故出缺时，在市人民代表大会闭会期间", .during, "", .permission, "由常务委员会补选"⟩
theorem rule_f389d2a4726d_16 (e : Evidence) :
    favorable (review check_f389d2a4726d_16 e) ↔ supported check_f389d2a4726d_16 e :=
  review_iff check_f389d2a4726d_16 e
example : tests check_f389d2a4726d_16 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第二十一条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出；
期间授权分支核对
-/
def check_f389d2a4726d_21 : Rule := ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间", .during, "", .permission, "先向常务委员会提出"⟩
theorem rule_f389d2a4726d_21 (e : Evidence) :
    favorable (review check_f389d2a4726d_21 e) ↔ supported check_f389d2a4726d_21 e :=
  review_iff check_f389d2a4726d_21 e
example : tests check_f389d2a4726d_21 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第三十条（节选）　常务委员会分组会议或者联组会议对议案或者有关报告进行审议时，应当通知有关部门派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_f389d2a4726d_30 : Rule := ⟨"常务委员会分组会议或者联组会议对议案或者有关报告进行审议时", .atEvent, "", .duty, "通知有关部门派人到会，听取意见，回答询问"⟩
theorem rule_f389d2a4726d_30 (e : Evidence) :
    favorable (review check_f389d2a4726d_30 e) ↔ supported check_f389d2a4726d_30 e :=
  review_iff check_f389d2a4726d_30 e
example : tests check_f389d2a4726d_30 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第五十七条（节选）　市人民代表大会会议期间，代表可以被推选或者受邀请列席主席团会议、专门委员会会议，发表意见。
期间授权分支核对
-/
def check_cad2e06e1f75_57 : Rule := ⟨"市人民代表大会会议期间", .during, "代表", .permission, "被推选或者受邀请列席主席团会议、专门委员会会议，发表意见"⟩
theorem rule_cad2e06e1f75_57 (e : Evidence) :
    favorable (review check_cad2e06e1f75_57 e) ↔ supported check_cad2e06e1f75_57 e :=
  review_iff check_cad2e06e1f75_57 e
example : tests check_cad2e06e1f75_57 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第六十六条（节选）　未按照本条例规定交存首期住宅专项维修资金的，开发建设单位或者公有住房售房单位不得将房屋交付购买人。
条件禁令分支核对
-/
def check_60b93c32470a_66 : Rule := ⟨"未按照本条例规定交存首期住宅专项维修资金的", .caseFact, "开发建设单位或者公有住房售房单位", .ban, "将房屋交付购买人"⟩
theorem rule_60b93c32470a_66 (e : Evidence) :
    favorable (review check_60b93c32470a_66 e) ↔ supported check_60b93c32470a_66 e :=
  review_iff check_60b93c32470a_66 e
example : tests check_60b93c32470a_66 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第十六条（节选）　因旧城区改建需要征收房屋，半数以上（不含半数）的被征收人认为征收补偿方案不符合本条例规定的，市、区人民政府应当组织召开由被征收人和公众代表参加的听证会，根据听证会情况修改征收补偿方案，并及时公布。
条件履责分支核对
-/
def check_bd5c2bb2fe08_16 : Rule := ⟨"因旧城区改建需要征收房屋，半数以上（不含半数）的被征收人认为征收补偿方案不符合本条例规定的", .caseFact, "市、区人民政府", .duty, "组织召开由被征收人和公众代表参加的听证会，根据听证会情况修改征收补偿方案，并及时公布"⟩
theorem rule_bd5c2bb2fe08_16 (e : Evidence) :
    favorable (review check_bd5c2bb2fe08_16 e) ↔ supported check_bd5c2bb2fe08_16 e :=
  review_iff check_bd5c2bb2fe08_16 e
example : tests check_bd5c2bb2fe08_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四十五条（节选）　房屋征收决定作出前，因自然灾害等不可抗力造成房屋灭失，并因拟进行房屋征收等原因未能恢复重建的，应当结合不动产权证书载明的用途、面积等信息及相关影像资料给予补偿。
条件履责分支核对
-/
def check_bd5c2bb2fe08_45 : Rule := ⟨"房屋征收决定作出前，因自然灾害等不可抗力造成房屋灭失，并因拟进行房屋征收等原因未能恢复重建的", .caseFact, "", .duty, "结合不动产权证书载明的用途、面积等信息及相关影像资料给予补偿"⟩
theorem rule_bd5c2bb2fe08_45 (e : Evidence) :
    favorable (review check_bd5c2bb2fe08_45 e) ↔ supported check_bd5c2bb2fe08_45 e :=
  review_iff check_bd5c2bb2fe08_45 e
example : tests check_bd5c2bb2fe08_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四十六条（节选）　补偿协议订立后，一方当事人不履行补偿协议约定义务的，另一方当事人可以依法提起诉讼。
条件授权分支核对
-/
def check_bd5c2bb2fe08_46 : Rule := ⟨"补偿协议订立后，一方当事人不履行补偿协议约定义务的", .caseFact, "另一方当事人", .permission, "依法提起诉讼"⟩
theorem rule_bd5c2bb2fe08_46 (e : Evidence) :
    favorable (review check_bd5c2bb2fe08_46 e) ↔ supported check_bd5c2bb2fe08_46 e :=
  review_iff check_bd5c2bb2fe08_46 e
example : tests check_bd5c2bb2fe08_46 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四十八条（节选）　其他方式无法送达时，采用公告送达的，应当在房屋征收部门或者政府网站上进行公告，同时在房屋征收范围内醒目位置予以张贴，并邀请街道（社区）等代表到场见证。
条件履责分支核对
-/
def check_bd5c2bb2fe08_48 : Rule := ⟨"其他方式无法送达时，采用公告送达的", .caseFact, "", .duty, "在房屋征收部门或者政府网站上进行公告，同时在房屋征收范围内醒目位置予以张贴，并邀请街道（社区）等代表到场见证"⟩
theorem rule_bd5c2bb2fe08_48 (e : Evidence) :
    favorable (review check_bd5c2bb2fe08_48 e) ↔ supported check_bd5c2bb2fe08_48 e :=
  review_iff check_bd5c2bb2fe08_48 e
example : tests check_bd5c2bb2fe08_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第八条（节选）　市、县（市）人民政府组织编制的总体规划，在报上一级人民政府审批前，应当先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见，交由本级人民政府研究处理。
事前履责分支核对
-/
def check_b6e1b55a61ba_8 : Rule := ⟨"市、县（市）人民政府组织编制的总体规划，在报上一级人民政府审批前", .before, "", .duty, "先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见，交由本级人民政府研究处理"⟩
theorem rule_b6e1b55a61ba_8 (e : Evidence) :
    favorable (review check_b6e1b55a61ba_8 e) ↔ supported check_b6e1b55a61ba_8 e :=
  review_iff check_b6e1b55a61ba_8 e
example : tests check_b6e1b55a61ba_8 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第二十六条（节选）　价格主管部门在确定和调整价格时，应当开展价格、成本调查，举行听证会，听取消费者、经营者和供热主管部门等有关方面的意见。
当时履责分支核对
-/
def check_46eb281add11_26 : Rule := ⟨"价格主管部门在确定和调整价格时", .atEvent, "", .duty, "开展价格、成本调查，举行听证会，听取消费者、经营者和供热主管部门等有关方面的意见"⟩
theorem rule_46eb281add11_26 (e : Evidence) :
    favorable (review check_46eb281add11_26 e) ↔ supported check_46eb281add11_26 e :=
  review_iff check_46eb281add11_26 e
example : tests check_46eb281add11_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
