import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第三条（节选）　开发、利用、节约、保护水资源和防治水害，应当坚持全面规划、统筹兼顾、标本兼治、综合利用、讲求效益的原则。
并列原则核对
-/
def check_0c97cf09bbbb_3 : Rule := ⟨.principles, "开发、利用、节约、保护水资源和防治水害，", "坚持", "全面规划", ["统筹兼顾", "标本兼治", "综合利用", "讲求效益"]⟩
theorem rule_0c97cf09bbbb_3 (e : Evidence) :
    review check_0c97cf09bbbb_3 e = .unmet ↔ gap check_0c97cf09bbbb_3 e :=
  gap_iff check_0c97cf09bbbb_3 e
example : tests check_0c97cf09bbbb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第十二条（节选）　开发、利用水资源，应当符合水资源规划和水污染防治规划。
规划方案核对
-/
def check_0c97cf09bbbb_12 : Rule := ⟨.planning, "开发、利用水资源，", "符合", "水资源规划和水污染防治规划", []⟩
theorem rule_0c97cf09bbbb_12 (e : Evidence) :
    review check_0c97cf09bbbb_12 e = .unmet ↔ gap check_0c97cf09bbbb_12 e :=
  gap_iff check_0c97cf09bbbb_12 e
example : tests check_0c97cf09bbbb_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第二十一条（节选）　在河流、湖泊设置排污口应当符合水功能区划、水资源保护和防洪规划的要求，
规划方案核对
-/
def check_0c97cf09bbbb_21 : Rule := ⟨.planning, "在河流、湖泊设置排污口", "符合", "水功能区划、水资源保护和防洪规划的要求", []⟩
theorem rule_0c97cf09bbbb_21 (e : Evidence) :
    review check_0c97cf09bbbb_21 e = .unmet ↔ gap check_0c97cf09bbbb_21 e :=
  gap_iff check_0c97cf09bbbb_21 e
example : tests check_0c97cf09bbbb_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第十九条（节选）　电动车集中停放和充电的场所应当符合相关消防安全技术标准，
标准规范核对
-/
def check_edf68f6de4a6_19 : Rule := ⟨.technical, "电动车集中停放和充电的场所", "符合", "相关消防安全技术标准", []⟩
theorem rule_edf68f6de4a6_19 (e : Evidence) :
    review check_edf68f6de4a6_19 e = .unmet ↔ gap check_edf68f6de4a6_19 e :=
  gap_iff check_edf68f6de4a6_19 e
example : tests check_edf68f6de4a6_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第二十二条（节选）　农村村民自建住房应当符合农村消防规划，
规划方案核对
-/
def check_edf68f6de4a6_22 : Rule := ⟨.planning, "农村村民自建住房", "符合", "农村消防规划", []⟩
theorem rule_edf68f6de4a6_22 (e : Evidence) :
    review check_edf68f6de4a6_22 e = .unmet ↔ gap check_edf68f6de4a6_22 e :=
  gap_iff check_edf68f6de4a6_22 e
example : tests check_edf68f6de4a6_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
