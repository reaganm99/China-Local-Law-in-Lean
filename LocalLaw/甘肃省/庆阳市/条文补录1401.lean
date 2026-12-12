import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第三条（节选）　农村住房建设管理应当遵循规划先行、适度集中、一户一宅、建新拆旧、风貌管控、保障质量的原则。
并列原则核对
-/
def check_f78c0f63a0fc_3 : Rule := ⟨.principles, "农村住房建设管理", "遵循", "规划先行", ["适度集中", "一户一宅", "建新拆旧", "风貌管控", "保障质量"]⟩
theorem rule_f78c0f63a0fc_3 (e : Evidence) :
    review check_f78c0f63a0fc_3 e = .unmet ↔ gap check_f78c0f63a0fc_3 e :=
  gap_iff check_f78c0f63a0fc_3 e
example : tests check_f78c0f63a0fc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第七条（节选）　农村居民点布局和建设用地规模应当遵循节约集约、因地制宜的原则合理规划。
规划方案核对
-/
def check_f78c0f63a0fc_7 : Rule := ⟨.planning, "农村居民点布局和建设用地规模", "遵循", "节约集约、因地制宜的原则合理规划", []⟩
theorem rule_f78c0f63a0fc_7 (e : Evidence) :
    review check_f78c0f63a0fc_7 e = .unmet ↔ gap check_f78c0f63a0fc_7 e :=
  gap_iff check_f78c0f63a0fc_7 e
example : tests check_f78c0f63a0fc_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第二十条（节选）　农村宅基地有偿腾退应当遵循依法自愿、因地制宜、合理补偿、科学利用的原则。
并列原则核对
-/
def check_f78c0f63a0fc_20 : Rule := ⟨.principles, "农村宅基地有偿腾退", "遵循", "依法自愿", ["因地制宜", "合理补偿", "科学利用"]⟩
theorem rule_f78c0f63a0fc_20 (e : Evidence) :
    review check_f78c0f63a0fc_20 e = .unmet ↔ gap check_f78c0f63a0fc_20 e :=
  gap_iff check_f78c0f63a0fc_20 e
example : tests check_f78c0f63a0fc_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第二十一条（节选）　农村住房标准设计图集、农村住房设计图纸应当符合国家规定的技术标准。
标准规范核对
-/
def check_f78c0f63a0fc_21 : Rule := ⟨.technical, "农村住房标准设计图集、农村住房设计图纸", "符合", "国家规定的技术标准", []⟩
theorem rule_f78c0f63a0fc_21 (e : Evidence) :
    review check_f78c0f63a0fc_21 e = .unmet ↔ gap check_f78c0f63a0fc_21 e :=
  gap_iff check_f78c0f63a0fc_21 e
example : tests check_f78c0f63a0fc_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第十八条（节选）　瓶装燃气实行统一配送经营，瓶装燃气的运输应当符合国家有关危险品安全运输规定。
规定要求核对
-/
def check_a9765f70e928_18 : Rule := ⟨.provisions, "瓶装燃气实行统一配送经营，瓶装燃气的运输", "符合", "国家有关危险品安全运输规定", []⟩
theorem rule_a9765f70e928_18 (e : Evidence) :
    review check_a9765f70e928_18 e = .unmet ↔ gap check_a9765f70e928_18 e :=
  gap_iff check_a9765f70e928_18 e
example : tests check_a9765f70e928_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第三十三条（节选）　储存、输配燃气的固定式压力容器、移动式压力容器、气瓶等列入特种设备目录的压力容器设备，应当符合国家有关规范和标准。
标准规范核对
-/
def check_a9765f70e928_33 : Rule := ⟨.technical, "储存、输配燃气的固定式压力容器、移动式压力容器、气瓶等列入特种设备目录的压力容器设备，", "符合", "国家有关规范和标准", []⟩
theorem rule_a9765f70e928_33 (e : Evidence) :
    review check_a9765f70e928_33 e = .unmet ↔ gap check_a9765f70e928_33 e :=
  gap_iff check_a9765f70e928_33 e
example : tests check_a9765f70e928_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第三十六条（节选）　改动方案应当符合燃气发展规划，
规划方案核对
-/
def check_a9765f70e928_36 : Rule := ⟨.planning, "改动方案", "符合", "燃气发展规划", []⟩
theorem rule_a9765f70e928_36 (e : Evidence) :
    review check_a9765f70e928_36 e = .unmet ↔ gap check_a9765f70e928_36 e :=
  gap_iff check_a9765f70e928_36 e
example : tests check_a9765f70e928_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
