import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二十三条（节选）　开展低空旅游项目，应当符合空域管理、安全监管、生态环境保护等有关规定。
符合要求核对
-/
def check_63da0db82e1a_23 : Rule := ⟨"开展低空旅游项目，", none, .matchRule, "空域管理、安全监管、生态环境保护等有关规定",
    "空域管理、安全监管、生态环境保护等有关规定", [], none⟩
theorem rule_63da0db82e1a_23 (e : Evidence) :
    review check_63da0db82e1a_23 e = .unmet ↔ gap check_63da0db82e1a_23 e :=
  gap_iff check_63da0db82e1a_23 e
example : tests check_63da0db82e1a_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第二条（节选）　本市行政区域内开展义务植树及相关活动，应当遵守本条例。
遵守执行核对
-/
def check_6ff530eceab7_2 : Rule := ⟨"本市行政区域内开展义务植树及相关活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6ff530eceab7_2 (e : Evidence) :
    review check_6ff530eceab7_2 e = .unmet ↔ gap check_6ff530eceab7_2 e :=
  gap_iff check_6ff530eceab7_2 e
example : tests check_6ff530eceab7_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第四条（节选）　管廊建设与管理应当遵循政府主导、科学规划、市场参与、有偿使用、安全运营的原则。
原则适用核对
-/
def check_b49acdd4bc7e_4 : Rule := ⟨"管廊建设与管理", none, .principle, "政府主导、科学规划、市场参与、有偿使用、安全运营的原则",
    "政府主导、科学规划、市场参与、有偿使用、安全运营的原则", [], none⟩
theorem rule_b49acdd4bc7e_4 (e : Evidence) :
    review check_b49acdd4bc7e_4 e = .unmet ↔ gap check_b49acdd4bc7e_4 e :=
  gap_iff check_b49acdd4bc7e_4 e
example : tests check_b49acdd4bc7e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第十四条（节选）　结婚双方根据当地的传统风俗习惯协议给予彩礼的，彩礼标准应当遵守村规民约、居民公约的规定。
遵守执行核对
-/
def check_80f7b6d93112_14 : Rule := ⟨"结婚双方根据当地的传统风俗习惯协议给予彩礼的，彩礼标准", none, .observe, "村规民约、居民公约的规定",
    "村规民约、居民公约的规定", [], none⟩
theorem rule_80f7b6d93112_14 (e : Evidence) :
    review check_80f7b6d93112_14 e = .unmet ↔ gap check_80f7b6d93112_14 e :=
  gap_iff check_80f7b6d93112_14 e
example : tests check_80f7b6d93112_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第三十条（节选）　全体市民在节庆或者其他时间进行祭祀活动，应当遵守法律法规和移风易俗的相关规定。
遵守执行核对
-/
def check_80f7b6d93112_30 : Rule := ⟨"全体市民在节庆或者其他时间进行祭祀活动，", none, .observe, "法律法规和移风易俗的相关规定",
    "法律法规和移风易俗的相关规定", [], none⟩
theorem rule_80f7b6d93112_30 (e : Evidence) :
    review check_80f7b6d93112_30 e = .unmet ↔ gap check_80f7b6d93112_30 e :=
  gap_iff check_80f7b6d93112_30 e
example : tests check_80f7b6d93112_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四条（节选）　绿色宜居城市建设，应当遵循绿色发展、科学管理、统筹规划、合理布局、全民参与的原则。
原则适用核对
-/
def check_bb8826a2bb84_4 : Rule := ⟨"绿色宜居城市建设，", none, .principle, "绿色发展、科学管理、统筹规划、合理布局、全民参与的原则",
    "绿色发展、科学管理、统筹规划、合理布局、全民参与的原则", [], none⟩
theorem rule_bb8826a2bb84_4 (e : Evidence) :
    review check_bb8826a2bb84_4 e = .unmet ↔ gap check_bb8826a2bb84_4 e :=
  gap_iff check_bb8826a2bb84_4 e
example : tests check_bb8826a2bb84_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三条（节选）　美丽乡村建设应当坚持政府主导、村民共建、多方参与、规划先行、生态优先、因地制宜的原则。
原则适用核对
-/
def check_8935f8495fab_3 : Rule := ⟨"美丽乡村建设", none, .principle, "政府主导、村民共建、多方参与、规划先行、生态优先、因地制宜的原则",
    "政府主导、村民共建、多方参与、规划先行、生态优先、因地制宜的原则", [], none⟩
theorem rule_8935f8495fab_3 (e : Evidence) :
    review check_8935f8495fab_3 e = .unmet ↔ gap check_8935f8495fab_3 e :=
  gap_iff check_8935f8495fab_3 e
example : tests check_8935f8495fab_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
