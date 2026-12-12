import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第十五条（节选）　投入传统村落的资金，根据保护和发展规划，由县级人民政府依法按照国家有关规定整合使用。
依法办理主体核对
-/
def check_bc7c48a1e45f_15 : Rule := ⟨"投入传统村落的资金，根据保护和发展规划，", "县级人民政府", .assigned, "按照国家有关规定整合使用"⟩
theorem rule_bc7c48a1e45f_15 (e : Evidence) :
    review check_bc7c48a1e45f_15 e = .confirmed ↔ verified check_bc7c48a1e45f_15 e :=
  verified_iff check_bc7c48a1e45f_15 e
example : tests check_bc7c48a1e45f_15 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第二十九条（节选）　对位于公园、游览参观点内的宗教活动场所，其所在地的县级以上人民政府应当依法协调、处理宗教活动场所与园林、林业、文物、旅游等方面的利益关系，维护宗教活动场所、宗教教职人员和信教公民的合法权益，保护正常的宗教活动。
依法履行事项核对
-/
def check_5ca8e990f689_29 : Rule := ⟨"对位于公园、游览参观点内的宗教活动场所，", "其所在地的县级以上人民政府", .duty, "协调、处理宗教活动场所与园林、林业、文物、旅游等方面的利益关系，维护宗教活动场所、宗教教职人员和信教公民的合法权益，保护正常的宗教活动"⟩
theorem rule_5ca8e990f689_29 (e : Evidence) :
    review check_5ca8e990f689_29 e = .confirmed ↔ verified check_5ca8e990f689_29 e :=
  verified_iff check_5ca8e990f689_29 e
example : tests check_5ca8e990f689_29 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二十五条（节选）　对丧失劳动能力，又无经济来源或者生活困难的归侨、侨眷及其子女，人民政府民政部门应当依法给予救济。
依法履行事项核对
-/
def check_a0ab15c35129_25 : Rule := ⟨"对丧失劳动能力，又无经济来源或者生活困难的归侨、侨眷及其子女，", "人民政府民政部门", .duty, "给予救济"⟩
theorem rule_a0ab15c35129_25 (e : Evidence) :
    review check_a0ab15c35129_25 e = .confirmed ↔ verified check_a0ab15c35129_25 e :=
  verified_iff check_a0ab15c35129_25 e
example : tests check_a0ab15c35129_25 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二十五条（节选）　涉嫌走私贩私的，由有关部门依法查处。
依法办理主体核对
-/
def check_ed63417f03ac_25 : Rule := ⟨"涉嫌走私贩私的，", "有关部门", .assigned, "查处"⟩
theorem rule_ed63417f03ac_25 (e : Evidence) :
    review check_ed63417f03ac_25 e = .confirmed ↔ verified check_ed63417f03ac_25 e :=
  verified_iff check_ed63417f03ac_25 e
example : tests check_ed63417f03ac_25 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第三十一条（节选）　本省行政区域内实行公务员管理的单位和参照公务员法管理的事业单位、社会团体应当依法为与本单位建立劳动关系的职工按照国家规定的费率缴纳工伤保险费。
依法履行事项核对
-/
def check_7494040a8b7c_31 : Rule := ⟨"", "本省行政区域内实行公务员管理的单位和参照公务员法管理的事业单位、社会团体", .duty, "为与本单位建立劳动关系的职工按照国家规定的费率缴纳工伤保险费"⟩
theorem rule_7494040a8b7c_31 (e : Evidence) :
    review check_7494040a8b7c_31 e = .confirmed ↔ verified check_7494040a8b7c_31 e :=
  verified_iff check_7494040a8b7c_31 e
example : tests check_7494040a8b7c_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第八条（节选）　有关行政监督部门应当依法公告对招标人、招标代理机构、招标从业人员、投标人、评标委员会成员、交易平台或者交易场所等违法行为的行政处理决定。
依法履行事项核对
-/
def check_f3c80488bb5b_8 : Rule := ⟨"", "有关行政监督部门", .duty, "公告对招标人、招标代理机构、招标从业人员、投标人、评标委员会成员、交易平台或者交易场所等违法行为的行政处理决定"⟩
theorem rule_f3c80488bb5b_8 (e : Evidence) :
    review check_f3c80488bb5b_8 e = .confirmed ↔ verified check_f3c80488bb5b_8 e :=
  verified_iff check_f3c80488bb5b_8 e
example : tests check_f3c80488bb5b_8 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第十四条（节选）　（三）跨行政区域的林地权属争议由其共同的上一级人民政府依法处理。
依法办理主体核对
-/
def check_8c6fef6b2cdb_14 : Rule := ⟨"（三）跨行政区域的林地权属争议", "其共同的上一级人民政府", .assigned, "处理"⟩
theorem rule_8c6fef6b2cdb_14 (e : Evidence) :
    review check_8c6fef6b2cdb_14 e = .confirmed ↔ verified check_8c6fef6b2cdb_14 e :=
  verified_iff check_8c6fef6b2cdb_14 e
example : tests check_8c6fef6b2cdb_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第五十二条（节选）　损坏、侵占无障碍设施或者改变无障碍设施用途的，由住房和城乡建设等有关行政主管部门依法处理。
依法办理主体核对
-/
def check_0cb752a9e8f6_52 : Rule := ⟨"损坏、侵占无障碍设施或者改变无障碍设施用途的，", "住房和城乡建设等有关行政主管部门", .assigned, "处理"⟩
theorem rule_0cb752a9e8f6_52 (e : Evidence) :
    review check_0cb752a9e8f6_52 e = .confirmed ↔ verified check_0cb752a9e8f6_52 e :=
  verified_iff check_0cb752a9e8f6_52 e
example : tests check_0cb752a9e8f6_52 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第十一条（节选）　市场准入负面清单以外的领域，民营经济组织可以依法平等进入。
依法许可事项核对
-/
def check_8717252db81a_11 : Rule := ⟨"市场准入负面清单以外的领域，", "民营经济组织", .permission, "平等进入"⟩
theorem rule_8717252db81a_11 (e : Evidence) :
    review check_8717252db81a_11 e = .confirmed ↔ verified check_8717252db81a_11 e :=
  verified_iff check_8717252db81a_11 e
example : tests check_8717252db81a_11 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第五十七条（节选）　对侵害众多消费者合法权益的行为，省消费者协会可以依法向人民法院提起公益诉讼。
依法许可事项核对
-/
def check_e89378e5bdcf_57 : Rule := ⟨"对侵害众多消费者合法权益的行为，", "省消费者协会", .permission, "向人民法院提起公益诉讼"⟩
theorem rule_e89378e5bdcf_57 (e : Evidence) :
    review check_e89378e5bdcf_57 e = .confirmed ↔ verified check_e89378e5bdcf_57 e :=
  verified_iff check_e89378e5bdcf_57 e
example : tests check_e89378e5bdcf_57 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
