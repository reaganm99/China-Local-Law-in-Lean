import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第六条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_797c8ad1598d_6 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_797c8ad1598d_6 (e : Evidence) :
    review check_797c8ad1598d_6 e = .fulfilled ∨ review check_797c8ad1598d_6 e = .exercised ∨
      review check_797c8ad1598d_6 e = .prohibited ↔ occurred check_797c8ad1598d_6 e :=
  event_iff check_797c8ad1598d_6 e
example : tests check_797c8ad1598d_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第七条（节选）　制定地方性法规应当适应经济社会发展和全面深化改革的要求，
正向行为及其限定核对
-/
def check_797c8ad1598d_7 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "经济社会发展和全面深化改革的要求"⟩
theorem rule_797c8ad1598d_7 (e : Evidence) :
    review check_797c8ad1598d_7 e = .fulfilled ∨ review check_797c8ad1598d_7 e = .exercised ∨
      review check_797c8ad1598d_7 e = .prohibited ↔ occurred check_797c8ad1598d_7 e :=
  event_iff check_797c8ad1598d_7 e
example : tests check_797c8ad1598d_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第八条（节选）　制定地方性法规，应当符合本市的具体情况和实际需要，
正向行为及其限定核对
-/
def check_797c8ad1598d_8 : Rule :=
  ⟨"制定地方性法规，", .duty, none, "符合", "本市的具体情况和实际需要"⟩
theorem rule_797c8ad1598d_8 (e : Evidence) :
    review check_797c8ad1598d_8 e = .fulfilled ∨ review check_797c8ad1598d_8 e = .exercised ∨
      review check_797c8ad1598d_8 e = .prohibited ↔ occurred check_797c8ad1598d_8 e :=
  event_iff check_797c8ad1598d_8 e
example : tests check_797c8ad1598d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第六十七条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_797c8ad1598d_67 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_797c8ad1598d_67 (e : Evidence) :
    review check_797c8ad1598d_67 e = .fulfilled ∨ review check_797c8ad1598d_67 e = .exercised ∨
      review check_797c8ad1598d_67 e = .prohibited ↔ occurred check_797c8ad1598d_67 e :=
  event_iff check_797c8ad1598d_67 e
example : tests check_797c8ad1598d_67 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第十八条（节选）　经依法批准的各项城乡规划的修改，应当符合《中华人民共和国城乡规划法》《山东省城乡规划条例》和本条例规定的条件、权限和程序，
正向行为及其限定核对
-/
def check_4a91a1a6dd0d_18 : Rule :=
  ⟨"经依法批准的各项城乡规划的修改，", .duty, none, "符合", "《中华人民共和国城乡规划法》《山东省城乡规划条例》和本条例规定的条件、权限和程序"⟩
theorem rule_4a91a1a6dd0d_18 (e : Evidence) :
    review check_4a91a1a6dd0d_18 e = .fulfilled ∨ review check_4a91a1a6dd0d_18 e = .exercised ∨
      review check_4a91a1a6dd0d_18 e = .prohibited ↔ occurred check_4a91a1a6dd0d_18 e :=
  event_iff check_4a91a1a6dd0d_18 e
example : tests check_4a91a1a6dd0d_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第六条（节选）　广播、电视、报刊、网络等公众媒体，以及机场、车站、码头、旅游景点等公共场所的经营或者管理单位应当加强城镇容貌和环境卫生法律、法规和相关知识的宣传，
正向行为及其限定核对
-/
def check_3d281de1720f_6 : Rule :=
  ⟨"广播、电视、报刊、网络等公众媒体，以及机场、车站、码头、旅游景点等公共场所的经营或者管理单位", .duty, none, "加强", "城镇容貌和环境卫生法律、法规和相关知识的宣传"⟩
theorem rule_3d281de1720f_6 (e : Evidence) :
    review check_3d281de1720f_6 e = .fulfilled ∨ review check_3d281de1720f_6 e = .exercised ∨
      review check_3d281de1720f_6 e = .prohibited ↔ occurred check_3d281de1720f_6 e :=
  event_iff check_3d281de1720f_6 e
example : tests check_3d281de1720f_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第十三条（节选）　对在责任区内发生的损害城镇容貌和环境卫生的行为，应当予以劝阻、制止；
正向行为及其限定核对
-/
def check_3d281de1720f_13 : Rule :=
  ⟨"对在责任区内发生的损害城镇容貌和环境卫生的行为，", .duty, none, "予以", "劝阻、制止"⟩
theorem rule_3d281de1720f_13 (e : Evidence) :
    review check_3d281de1720f_13 e = .fulfilled ∨ review check_3d281de1720f_13 e = .exercised ∨
      review check_3d281de1720f_13 e = .prohibited ↔ occurred check_3d281de1720f_13 e :=
  event_iff check_3d281de1720f_13 e
example : tests check_3d281de1720f_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第二十六条（节选）　使用休闲船舶从事海上休闲活动的经营人，应当具备企业法人资格，
正向行为及其限定核对
-/
def check_2e3bed6c48d0_26 : Rule :=
  ⟨"使用休闲船舶从事海上休闲活动的经营人，", .duty, none, "具备", "企业法人资格"⟩
theorem rule_2e3bed6c48d0_26 (e : Evidence) :
    review check_2e3bed6c48d0_26 e = .fulfilled ∨ review check_2e3bed6c48d0_26 e = .exercised ∨
      review check_2e3bed6c48d0_26 e = .prohibited ↔ occurred check_2e3bed6c48d0_26 e :=
  event_iff check_2e3bed6c48d0_26 e
example : tests check_2e3bed6c48d0_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十三条（节选）　编制和修改海岸带保护规划，应当进行科学论证，
正向行为及其限定核对
-/
def check_1613ce2759a8_13 : Rule :=
  ⟨"编制和修改海岸带保护规划，", .duty, none, "进行", "科学论证"⟩
theorem rule_1613ce2759a8_13 (e : Evidence) :
    review check_1613ce2759a8_13 e = .fulfilled ∨ review check_1613ce2759a8_13 e = .exercised ∨
      review check_1613ce2759a8_13 e = .prohibited ↔ occurred check_1613ce2759a8_13 e :=
  event_iff check_1613ce2759a8_13 e
example : tests check_1613ce2759a8_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第二十四条（节选）　海岸带范围内的民俗旅游村、宾馆、饭店等单位及居住区，排放的污水应当纳入城镇污水处理设施（厂）集中处理；
正向行为及其限定核对
-/
def check_1613ce2759a8_24 : Rule :=
  ⟨"海岸带范围内的民俗旅游村、宾馆、饭店等单位及居住区，排放的污水", .duty, none, "纳入", "城镇污水处理设施（厂）集中处理"⟩
theorem rule_1613ce2759a8_24 (e : Evidence) :
    review check_1613ce2759a8_24 e = .fulfilled ∨ review check_1613ce2759a8_24 e = .exercised ∨
      review check_1613ce2759a8_24 e = .prohibited ↔ occurred check_1613ce2759a8_24 e :=
  event_iff check_1613ce2759a8_24 e
example : tests check_1613ce2759a8_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第二十六条（节选）　滨海旅游项目应当进行差异化开发，
正向行为及其限定核对
-/
def check_1613ce2759a8_26 : Rule :=
  ⟨"滨海旅游项目", .duty, none, "进行", "差异化开发"⟩
theorem rule_1613ce2759a8_26 (e : Evidence) :
    review check_1613ce2759a8_26 e = .fulfilled ∨ review check_1613ce2759a8_26 e = .exercised ∨
      review check_1613ce2759a8_26 e = .prohibited ↔ occurred check_1613ce2759a8_26 e :=
  event_iff check_1613ce2759a8_26 e
example : tests check_1613ce2759a8_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第十八条（节选）　公民应当尊重他人的健康权利和利益，
正向行为及其限定核对
-/
def check_43baf589ed49_18 : Rule :=
  ⟨"公民", .duty, none, "尊重", "他人的健康权利和利益"⟩
theorem rule_43baf589ed49_18 (e : Evidence) :
    review check_43baf589ed49_18 e = .fulfilled ∨ review check_43baf589ed49_18 e = .exercised ∨
      review check_43baf589ed49_18 e = .prohibited ↔ occurred check_43baf589ed49_18 e :=
  event_iff check_43baf589ed49_18 e
example : tests check_43baf589ed49_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
