import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十二条（节选）　从事旅游资源开发活动应当事先制定专项保护利用方案，
正向行为及其限定核对
-/
def check_6d8022041311_12 : Rule :=
  ⟨"从事旅游资源开发活动", .duty, (some "事先"), "制定", "专项保护利用方案"⟩
theorem rule_6d8022041311_12 (e : Evidence) :
    review check_6d8022041311_12 e = .fulfilled ∨ review check_6d8022041311_12 e = .exercised ∨
      review check_6d8022041311_12 e = .prohibited ↔ occurred check_6d8022041311_12 e :=
  event_iff check_6d8022041311_12 e
example : tests check_6d8022041311_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第四条（节选）　公园事业的发展应当体现公益性质，
正向行为及其限定核对
-/
def check_d3134a3c0314_4 : Rule :=
  ⟨"公园事业的发展", .duty, none, "体现", "公益性质"⟩
theorem rule_d3134a3c0314_4 (e : Evidence) :
    review check_d3134a3c0314_4 e = .fulfilled ∨ review check_d3134a3c0314_4 e = .exercised ∨
      review check_d3134a3c0314_4 e = .prohibited ↔ occurred check_d3134a3c0314_4 e :=
  event_iff check_d3134a3c0314_4 e
example : tests check_d3134a3c0314_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第五条（节选）　制定地方性法规，应当体现人民的意志，
正向行为及其限定核对
-/
def check_7c2358d84109_5 : Rule :=
  ⟨"制定地方性法规，", .duty, none, "体现", "人民的意志"⟩
theorem rule_7c2358d84109_5 (e : Evidence) :
    review check_7c2358d84109_5 e = .fulfilled ∨ review check_7c2358d84109_5 e = .exercised ∨
      review check_7c2358d84109_5 e = .prohibited ↔ occurred check_7c2358d84109_5 e :=
  event_iff check_7c2358d84109_5 e
example : tests check_7c2358d84109_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第七条（节选）　制定地方性法规，应当符合本市的具体情况和实际需要，
正向行为及其限定核对
-/
def check_7c2358d84109_7 : Rule :=
  ⟨"制定地方性法规，", .duty, none, "符合", "本市的具体情况和实际需要"⟩
theorem rule_7c2358d84109_7 (e : Evidence) :
    review check_7c2358d84109_7 e = .fulfilled ∨ review check_7c2358d84109_7 e = .exercised ∨
      review check_7c2358d84109_7 e = .prohibited ↔ occurred check_7c2358d84109_7 e :=
  event_iff check_7c2358d84109_7 e
example : tests check_7c2358d84109_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第五十七条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_7c2358d84109_57 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_7c2358d84109_57 (e : Evidence) :
    review check_7c2358d84109_57 e = .fulfilled ∨ review check_7c2358d84109_57 e = .exercised ∨
      review check_7c2358d84109_57 e = .prohibited ↔ occurred check_7c2358d84109_57 e :=
  event_iff check_7c2358d84109_57 e
example : tests check_7c2358d84109_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第十六条（节选）　在文物保护单位的建设控制地带内，不得建设污染文物保护单位及其环境的设施，
禁止行为与对象同案核对
-/
def check_02008b6a3c1d_16 : Rule :=
  ⟨"在文物保护单位的建设控制地带内，", .ban, none, "建设", "污染文物保护单位及其环境的设施"⟩
theorem rule_02008b6a3c1d_16 (e : Evidence) :
    review check_02008b6a3c1d_16 e = .fulfilled ∨ review check_02008b6a3c1d_16 e = .exercised ∨
      review check_02008b6a3c1d_16 e = .prohibited ↔ occurred check_02008b6a3c1d_16 e :=
  event_iff check_02008b6a3c1d_16 e
example : tests check_02008b6a3c1d_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第十五条（节选）　在港口水域、安全作业区，以及港口水域外的锚地、航道内，禁止从事养殖、种植、捕捞等影响海上交通安全的作业或者活动。
禁止行为与对象同案核对
-/
def check_7d936bc43c44_15 : Rule :=
  ⟨"在港口水域、安全作业区，以及港口水域外的锚地、航道内，", .ban, none, "从事", "养殖、种植、捕捞等影响海上交通安全的作业或者活动"⟩
theorem rule_7d936bc43c44_15 (e : Evidence) :
    review check_7d936bc43c44_15 e = .fulfilled ∨ review check_7d936bc43c44_15 e = .exercised ∨
      review check_7d936bc43c44_15 e = .prohibited ↔ occurred check_7d936bc43c44_15 e :=
  event_iff check_7d936bc43c44_15 e
example : tests check_7d936bc43c44_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第二十九条（节选）　从事海上休闲活动的经营者，应当依法办理市场主体登记，
正向行为及其限定核对
-/
def check_7d936bc43c44_29 : Rule :=
  ⟨"从事海上休闲活动的经营者，", .duty, (some "依法"), "办理", "市场主体登记"⟩
theorem rule_7d936bc43c44_29 (e : Evidence) :
    review check_7d936bc43c44_29 e = .fulfilled ∨ review check_7d936bc43c44_29 e = .exercised ∨
      review check_7d936bc43c44_29 e = .prohibited ↔ occurred check_7d936bc43c44_29 e :=
  event_iff check_7d936bc43c44_29 e
example : tests check_7d936bc43c44_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第十七条（节选）　编制海岸带保护与利用规划，应当进行科学论证，
正向行为及其限定核对
-/
def check_12cac828da32_17 : Rule :=
  ⟨"编制海岸带保护与利用规划，", .duty, none, "进行", "科学论证"⟩
theorem rule_12cac828da32_17 (e : Evidence) :
    review check_12cac828da32_17 e = .fulfilled ∨ review check_12cac828da32_17 e = .exercised ∨
      review check_12cac828da32_17 e = .prohibited ↔ occurred check_12cac828da32_17 e :=
  event_iff check_12cac828da32_17 e
example : tests check_12cac828da32_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第二十九条（节选）　海滨旅游项目开发应当保护海岸带自然环境、保持生态和文化多样性，
正向行为及其限定核对
-/
def check_12cac828da32_29 : Rule :=
  ⟨"海滨旅游项目开发", .duty, none, "保护", "海岸带自然环境、保持生态和文化多样性"⟩
theorem rule_12cac828da32_29 (e : Evidence) :
    review check_12cac828da32_29 e = .fulfilled ∨ review check_12cac828da32_29 e = .exercised ∨
      review check_12cac828da32_29 e = .prohibited ↔ occurred check_12cac828da32_29 e :=
  event_iff check_12cac828da32_29 e
example : tests check_12cac828da32_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十四条（节选）　海岸带范围内的民俗旅游村、宾馆、饭店等单位及居住区，排放的污水应当纳入城镇污水处理厂集中处理；
正向行为及其限定核对
-/
def check_12cac828da32_34 : Rule :=
  ⟨"海岸带范围内的民俗旅游村、宾馆、饭店等单位及居住区，排放的污水", .duty, none, "纳入", "城镇污水处理厂集中处理"⟩
theorem rule_12cac828da32_34 (e : Evidence) :
    review check_12cac828da32_34 e = .fulfilled ∨ review check_12cac828da32_34 e = .exercised ∨
      review check_12cac828da32_34 e = .prohibited ↔ occurred check_12cac828da32_34 e :=
  event_iff check_12cac828da32_34 e
example : tests check_12cac828da32_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四十三条（节选）　确需利用海岸带开发建设的产业项目，应当符合单位土地面积投资强度和效用指标等规定，
正向行为及其限定核对
-/
def check_12cac828da32_43 : Rule :=
  ⟨"确需利用海岸带开发建设的产业项目，", .duty, none, "符合", "单位土地面积投资强度和效用指标等规定"⟩
theorem rule_12cac828da32_43 (e : Evidence) :
    review check_12cac828da32_43 e = .fulfilled ∨ review check_12cac828da32_43 e = .exercised ∨
      review check_12cac828da32_43 e = .prohibited ↔ occurred check_12cac828da32_43 e :=
  event_iff check_12cac828da32_43 e
example : tests check_12cac828da32_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
