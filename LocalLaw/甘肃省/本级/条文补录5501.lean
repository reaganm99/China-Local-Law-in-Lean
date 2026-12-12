import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第十五条（节选）　对危害炳灵寺石窟文物安全及破坏其历史风貌的建筑物、构筑物，由省人民政府依法调查处理，必要时，对该建筑物、构筑物予以拆迁。
依法办理主体核对
-/
def check_7e3216d586dd_15 : Rule := ⟨"对危害炳灵寺石窟文物安全及破坏其历史风貌的建筑物、构筑物，", "省人民政府", .assigned, "调查处理，必要时，对该建筑物、构筑物予以拆迁"⟩
theorem rule_7e3216d586dd_15 (e : Evidence) :
    review check_7e3216d586dd_15 e = .confirmed ↔ verified check_7e3216d586dd_15 e :=
  verified_iff check_7e3216d586dd_15 e
example : tests check_7e3216d586dd_15 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十一条（节选）　对在农村饮用水供水建设、管理、运营、科学研究等方面成绩显著的单位与个人，由人民政府依法给予表彰和奖励。
依法办理主体核对
-/
def check_8a8a1fd97796_11 : Rule := ⟨"对在农村饮用水供水建设、管理、运营、科学研究等方面成绩显著的单位与个人，", "人民政府", .assigned, "给予表彰和奖励"⟩
theorem rule_8a8a1fd97796_11 (e : Evidence) :
    review check_8a8a1fd97796_11 e = .confirmed ↔ verified check_8a8a1fd97796_11 e :=
  verified_iff check_8a8a1fd97796_11 e
example : tests check_8a8a1fd97796_11 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十三条（节选）　因当事人一方利用合同进行违法活动，使另一方遭受经济损失的，工商行政管理部门和其他有关行政主管部门应当依法责令违法当事人予以赔偿，维护受害人的合法权益。
依法履行事项核对
-/
def check_997b5354c23e_13 : Rule := ⟨"因当事人一方利用合同进行违法活动，使另一方遭受经济损失的，", "工商行政管理部门和其他有关行政主管部门", .duty, "责令违法当事人予以赔偿，维护受害人的合法权益"⟩
theorem rule_997b5354c23e_13 (e : Evidence) :
    review check_997b5354c23e_13 e = .confirmed ↔ verified check_997b5354c23e_13 e :=
  verified_iff check_997b5354c23e_13 e
example : tests check_997b5354c23e_13 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第五十二条（节选）　对执法检查中发现的涉嫌违法问题，交由有关机关依法处理。
依法办理主体核对
-/
def check_e774851a4655_52 : Rule := ⟨"对执法检查中发现的涉嫌违法问题，交", "有关机关", .assigned, "处理"⟩
theorem rule_e774851a4655_52 (e : Evidence) :
    review check_e774851a4655_52 e = .confirmed ↔ verified check_e774851a4655_52 e :=
  verified_iff check_e774851a4655_52 e
example : tests check_e774851a4655_52 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第二十四条（节选）　招标人或者招标代理机构应当依法随机抽取符合法律规定人数的有关技术、经济等方面的专家，组成评标委员会。
依法履行事项核对
-/
def check_bbe0c75b8c95_24 : Rule := ⟨"", "招标人或者招标代理机构", .duty, "随机抽取符合法律规定人数的有关技术、经济等方面的专家，组成评标委员会"⟩
theorem rule_bbe0c75b8c95_24 (e : Evidence) :
    review check_bbe0c75b8c95_24 e = .confirmed ↔ verified check_bbe0c75b8c95_24 e :=
  verified_iff check_bbe0c75b8c95_24 e
example : tests check_bbe0c75b8c95_24 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三十一条（节选）　旅游经营者应当依法办理注册登记，取得营业执照；
依法履行事项核对
-/
def check_00a1e21648f1_31 : Rule := ⟨"", "旅游经营者", .duty, "办理注册登记，取得营业执照"⟩
theorem rule_00a1e21648f1_31 (e : Evidence) :
    review check_00a1e21648f1_31 e = .confirmed ↔ verified check_00a1e21648f1_31 e :=
  verified_iff check_00a1e21648f1_31 e
example : tests check_00a1e21648f1_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五十八条（节选）　对侵害众多消费者合法权益的行为，省消费者协会可以依法向人民法院提起公益诉讼。
依法许可事项核对
-/
def check_f0d85173c229_58 : Rule := ⟨"对侵害众多消费者合法权益的行为，", "省消费者协会", .permission, "向人民法院提起公益诉讼"⟩
theorem rule_f0d85173c229_58 (e : Evidence) :
    review check_f0d85173c229_58 e = .confirmed ↔ verified check_f0d85173c229_58 e :=
  verified_iff check_f0d85173c229_58 e
example : tests check_f0d85173c229_58 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第二十九条（节选）　城市管理执法部门应当依法对城市户外公共场所未取得登记卡的食品小摊点实施监督检查。
依法履行事项核对
-/
def check_7331dedaea1a_29 : Rule := ⟨"", "城市管理执法部门", .duty, "对城市户外公共场所未取得登记卡的食品小摊点实施监督检查"⟩
theorem rule_7331dedaea1a_29 (e : Evidence) :
    review check_7331dedaea1a_29 e = .confirmed ↔ verified check_7331dedaea1a_29 e :=
  verified_iff check_7331dedaea1a_29 e
example : tests check_7331dedaea1a_29 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
