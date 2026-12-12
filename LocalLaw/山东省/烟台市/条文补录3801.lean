import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第三条（节选）　养老服务应当遵循政府主导、社会参与、市场运作、保障基本、普惠多样的原则。
原则适用核对
-/
def check_bd1639866ec0_3 : Rule := ⟨"养老服务", none, .principle, "政府主导、社会参与、市场运作、保障基本、普惠多样的原则",
    "政府主导、社会参与、市场运作、保障基本、普惠多样的原则", [], none⟩
theorem rule_bd1639866ec0_3 (e : Evidence) :
    review check_bd1639866ec0_3 e = .unmet ↔ gap check_bd1639866ec0_3 e :=
  gap_iff check_bd1639866ec0_3 e
example : tests check_bd1639866ec0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第二十六条（节选）　以公建民营、委托管理等方式运营的养老机构，应当按照相关协议优先保障经济困难、高龄、失能、计划生育特殊家庭等老年人的服务需求。
依规办理核对
-/
def check_bd1639866ec0_26 : Rule := ⟨"以公建民营、委托管理等方式运营的养老机构，", none, .applyRule, "相关协议",
    "相关协议", [], some "优先保障经济困难、高龄、失能、计划生育特殊家庭等老年人的服务需求"⟩
theorem rule_bd1639866ec0_26 (e : Evidence) :
    review check_bd1639866ec0_26 e = .unmet ↔ gap check_bd1639866ec0_26 e :=
  gap_iff check_bd1639866ec0_26 e
example : tests check_bd1639866ec0_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第二十八条（节选）　城市供水水质应当符合国家《生活饮用水卫生标准》。
符合要求核对
-/
def check_331ac3496683_28 : Rule := ⟨"城市供水水质", none, .matchRule, "国家《生活饮用水卫生标准》",
    "国家《生活饮用水卫生标准》", [], none⟩
theorem rule_331ac3496683_28 (e : Evidence) :
    review check_331ac3496683_28 e = .unmet ↔ gap check_331ac3496683_28 e :=
  gap_iff check_331ac3496683_28 e
example : tests check_331ac3496683_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第三条（节选）　山体保护应当遵循保护优先、统筹规划、分类管理、公众参与的原则。
原则适用核对
-/
def check_7fc810291c8b_3 : Rule := ⟨"山体保护", none, .principle, "保护优先、统筹规划、分类管理、公众参与的原则",
    "保护优先、统筹规划、分类管理、公众参与的原则", [], none⟩
theorem rule_7fc810291c8b_3 (e : Evidence) :
    review check_7fc810291c8b_3 e = .unmet ↔ gap check_7fc810291c8b_3 e :=
  gap_iff check_7fc810291c8b_3 e
example : tests check_7fc810291c8b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第二条（节选）　在本市管辖海域内从事航行、勘探、开发、生产、旅游、科学研究以及其他活动，或者在本市沿海陆域内从事影响海洋生态环境活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_e4c982dcb40d_2 : Rule := ⟨"在本市管辖海域内从事航行、勘探、开发、生产、旅游、科学研究以及其他活动，或者在本市沿海陆域内从事影响海洋生态环境活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e4c982dcb40d_2 (e : Evidence) :
    review check_e4c982dcb40d_2 e = .unmet ↔ gap check_e4c982dcb40d_2 e :=
  gap_iff check_e4c982dcb40d_2 e
example : tests check_e4c982dcb40d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态优先、因地制宜、规划引领、统筹推进、政府主导、社会参与的原则。
原则适用核对
-/
def check_dc5d019adc77_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态优先、因地制宜、规划引领、统筹推进、政府主导、社会参与的原则",
    "生态优先、因地制宜、规划引领、统筹推进、政府主导、社会参与的原则", [], none⟩
theorem rule_dc5d019adc77_3 (e : Evidence) :
    review check_dc5d019adc77_3 e = .unmet ↔ gap check_dc5d019adc77_3 e :=
  gap_iff check_dc5d019adc77_3 e
example : tests check_dc5d019adc77_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第三条（节选）　饮用水水源保护应当坚持保护优先、预防为主、防治结合、持续改善、保障有力的原则。
原则适用核对
-/
def check_d9ce413369ea_3 : Rule := ⟨"饮用水水源保护", none, .principle, "保护优先、预防为主、防治结合、持续改善、保障有力的原则",
    "保护优先、预防为主、防治结合、持续改善、保障有力的原则", [], none⟩
theorem rule_d9ce413369ea_3 (e : Evidence) :
    review check_d9ce413369ea_3 e = .unmet ↔ gap check_d9ce413369ea_3 e :=
  gap_iff check_d9ce413369ea_3 e
example : tests check_d9ce413369ea_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
