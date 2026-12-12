import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十条（节选）　政府有关部门应当依法加大反垄断和反不正当竞争执法力度，有效预防和制止市场经济活动中的垄断行为、不正当竞争行为以及滥用行政权力排除、限制竞争的行为，营造公平竞争的市场环境。
依法履行事项核对
-/
def check_91637a509686_50 : Rule := ⟨"", "政府有关部门", .duty, "加大反垄断和反不正当竞争执法力度，有效预防和制止市场经济活动中的垄断行为、不正当竞争行为以及滥用行政权力排除、限制竞争的行为，营造公平竞争的市场环境"⟩
theorem rule_91637a509686_50 (e : Evidence) :
    review check_91637a509686_50 e = .confirmed ↔ verified check_91637a509686_50 e :=
  verified_iff check_91637a509686_50 e
example : tests check_91637a509686_50 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第十六条（节选）　对涉及面广、影响深远的重大经济事项，省人大常委会应当依法提请省人民代表大会审议。
依法履行事项核对
-/
def check_45e8c844b237_16 : Rule := ⟨"对涉及面广、影响深远的重大经济事项，", "省人大常委会", .duty, "提请省人民代表大会审议"⟩
theorem rule_45e8c844b237_16 (e : Evidence) :
    review check_45e8c844b237_16 e = .confirmed ↔ verified check_45e8c844b237_16 e :=
  verified_iff check_45e8c844b237_16 e
example : tests check_45e8c844b237_16 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第十条（节选）　给供用电设施产权人造成损失的，侵权人应当依法赔偿损失。
依法履行事项核对
-/
def check_84dfb87b5f1a_10 : Rule := ⟨"给供用电设施产权人造成损失的，", "侵权人", .duty, "赔偿损失"⟩
theorem rule_84dfb87b5f1a_10 (e : Evidence) :
    review check_84dfb87b5f1a_10 e = .confirmed ↔ verified check_84dfb87b5f1a_10 e :=
  verified_iff check_84dfb87b5f1a_10 e
example : tests check_84dfb87b5f1a_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第三十九条（节选）　监察、价格、财政等部门应当依法制止并及时查处对外来投资企业的乱收费、乱罚款、乱摊派、乱检查以及侵犯企业经营自主权等违法行为。
依法履行事项核对
-/
def check_29ddc9b31494_39 : Rule := ⟨"", "监察、价格、财政等部门", .duty, "制止并及时查处对外来投资企业的乱收费、乱罚款、乱摊派、乱检查以及侵犯企业经营自主权等违法行为"⟩
theorem rule_29ddc9b31494_39 (e : Evidence) :
    review check_29ddc9b31494_39 e = .confirmed ↔ verified check_29ddc9b31494_39 e :=
  verified_iff check_29ddc9b31494_39 e
example : tests check_29ddc9b31494_39 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第十九条（节选）　评标由招标人依法组建的评标委员会负责。
依法办理主体核对
-/
def check_15849bb47fa9_19 : Rule := ⟨"评标", "招标人", .assigned, "组建的评标委员会负责"⟩
theorem rule_15849bb47fa9_19 (e : Evidence) :
    review check_15849bb47fa9_19 e = .confirmed ↔ verified check_15849bb47fa9_19 e :=
  verified_iff check_15849bb47fa9_19 e
example : tests check_15849bb47fa9_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第六十九条（节选）　因污染、破坏抚仙湖流域生态环境造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_825220ef7a38_69 : Rule := ⟨"因污染、破坏抚仙湖流域生态环境造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_825220ef7a38_69 (e : Evidence) :
    review check_825220ef7a38_69 e = .confirmed ↔ verified check_825220ef7a38_69 e :=
  verified_iff check_825220ef7a38_69 e
example : tests check_825220ef7a38_69 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第七十条（节选）　因污染星云湖流域环境、破坏星云湖流域生态造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_ca9129c41251_70 : Rule := ⟨"因污染星云湖流域环境、破坏星云湖流域生态造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_ca9129c41251_70 (e : Evidence) :
    review check_ca9129c41251_70 e = .confirmed ↔ verified check_ca9129c41251_70 e :=
  verified_iff check_ca9129c41251_70 e
example : tests check_ca9129c41251_70 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第六十九条（节选）　因污染杞麓湖流域环境、破坏杞麓湖流域生态造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_3987c82b6028_69 : Rule := ⟨"因污染杞麓湖流域环境、破坏杞麓湖流域生态造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_3987c82b6028_69 (e : Evidence) :
    review check_3987c82b6028_69 e = .confirmed ↔ verified check_3987c82b6028_69 e :=
  verified_iff check_3987c82b6028_69 e
example : tests check_3987c82b6028_69 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第二十二条（节选）　水利工程需要降低等级或者报废的，水利工程管理单位应当依法委托有相应资质的单位鉴定，报经有管辖权的行政部门提出处理意见，并报工程所在地水行政主管部门备案。
依法履行事项核对
-/
def check_9b95c1a0a03f_22 : Rule := ⟨"水利工程需要降低等级或者报废的，", "水利工程管理单位", .duty, "委托有相应资质的单位鉴定，报经有管辖权的行政部门提出处理意见，并报工程所在地水行政主管部门备案"⟩
theorem rule_9b95c1a0a03f_22 (e : Evidence) :
    review check_9b95c1a0a03f_22 e = .confirmed ↔ verified check_9b95c1a0a03f_22 e :=
  verified_iff check_9b95c1a0a03f_22 e
example : tests check_9b95c1a0a03f_22 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第七十三条（节选）　因污染泸沽湖流域环境、破坏泸沽湖流域生态造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_73344a18beca_73 : Rule := ⟨"因污染泸沽湖流域环境、破坏泸沽湖流域生态造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_73344a18beca_73 (e : Evidence) :
    review check_73344a18beca_73 e = .confirmed ↔ verified check_73344a18beca_73 e :=
  verified_iff check_73344a18beca_73 e
example : tests check_73344a18beca_73 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第八十二条（节选）　因污染滇池流域环境、破坏滇池流域生态造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_d6c95ee6fdca_82 : Rule := ⟨"因污染滇池流域环境、破坏滇池流域生态造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_d6c95ee6fdca_82 (e : Evidence) :
    review check_d6c95ee6fdca_82 e = .confirmed ↔ verified check_d6c95ee6fdca_82 e :=
  verified_iff check_d6c95ee6fdca_82 e
example : tests check_d6c95ee6fdca_82 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第六十七条（节选）　因污染程海流域环境、破坏程海流域生态造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_aa0082819e1f_67 : Rule := ⟨"因污染程海流域环境、破坏程海流域生态造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_aa0082819e1f_67 (e : Evidence) :
    review check_aa0082819e1f_67 e = .confirmed ↔ verified check_aa0082819e1f_67 e :=
  verified_iff check_aa0082819e1f_67 e
example : tests check_aa0082819e1f_67 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第三十四条（节选）　因污染入湖河道环境、破坏入湖河道生态造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_4579c6346962_34 : Rule := ⟨"因污染入湖河道环境、破坏入湖河道生态造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_4579c6346962_34 (e : Evidence) :
    review check_4579c6346962_34 e = .confirmed ↔ verified check_4579c6346962_34 e :=
  verified_iff check_4579c6346962_34 e
example : tests check_4579c6346962_34 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第七十二条（节选）　因污染阳宗海保护区环境、破坏阳宗海保护区生态造成他人损害的，侵权人应当依法承担侵权责任。
依法履行事项核对
-/
def check_a6c1c93fcfac_72 : Rule := ⟨"因污染阳宗海保护区环境、破坏阳宗海保护区生态造成他人损害的，", "侵权人", .duty, "承担侵权责任"⟩
theorem rule_a6c1c93fcfac_72 (e : Evidence) :
    review check_a6c1c93fcfac_72 e = .confirmed ↔ verified check_a6c1c93fcfac_72 e :=
  verified_iff check_a6c1c93fcfac_72 e
example : tests check_a6c1c93fcfac_72 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
