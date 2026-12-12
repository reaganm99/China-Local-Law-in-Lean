import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第三条（节选）　村民住房建设应当遵循规划先行、先批后建、一户一宅、适度集中的原则。
并列原则核对
-/
def check_381442d90b91_3 : Rule := ⟨.principles, "村民住房建设", "遵循", "规划先行", ["先批后建", "一户一宅", "适度集中"]⟩
theorem rule_381442d90b91_3 (e : Evidence) :
    review check_381442d90b91_3 e = .unmet ↔ gap check_381442d90b91_3 e :=
  gap_iff check_381442d90b91_3 e
example : tests check_381442d90b91_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市危险货物道路运输站场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bed1052ce
原文节选
第三条（节选）　危货站（场）选址应当符合国土空间规划、国家相关安全生产规范和消防、环境评价的强制性要求，
规定要求核对
-/
def check_8054b392227b_3 : Rule := ⟨.provisions, "危货站（场）选址", "符合", "国土空间规划、国家相关安全生产规范和消防、环境评价的强制性要求", []⟩
theorem rule_8054b392227b_3 (e : Evidence) :
    review check_8054b392227b_3 e = .unmet ↔ gap check_8054b392227b_3 e :=
  gap_iff check_8054b392227b_3 e
example : tests check_8054b392227b_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第三条（节选）　地下管线管理应当遵循综合协调、规划引领、统筹建设、信息共享、保障安全的原则。
并列原则核对
-/
def check_3e4fb5724ef6_3 : Rule := ⟨.principles, "地下管线管理", "遵循", "综合协调", ["规划引领", "统筹建设", "信息共享", "保障安全"]⟩
theorem rule_3e4fb5724ef6_3 (e : Evidence) :
    review check_3e4fb5724ef6_3 e = .unmet ↔ gap check_3e4fb5724ef6_3 e :=
  gap_iff check_3e4fb5724ef6_3 e
example : tests check_3e4fb5724ef6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第十八条（节选）　山体水体保护规划范围内新建、改建、扩建建筑物、构筑物和设施，应当遵守山体水体保护规划的规定，
规划方案核对
-/
def check_0a46cba3cfdc_18 : Rule := ⟨.planning, "山体水体保护规划范围内新建、改建、扩建建筑物、构筑物和设施，", "遵守", "山体水体保护规划的规定", []⟩
theorem rule_0a46cba3cfdc_18 (e : Evidence) :
    review check_0a46cba3cfdc_18 e = .unmet ↔ gap check_0a46cba3cfdc_18 e :=
  gap_iff check_0a46cba3cfdc_18 e
example : tests check_0a46cba3cfdc_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第十三条（节选）　在铁山水库饮用水水源准保护区内应当遵循规划先行、严格审批、适度集中的原则，
并列原则核对
-/
def check_827314f744c9_13 : Rule := ⟨.principles, "在铁山水库饮用水水源准保护区内", "遵循", "规划先行", ["严格审批", "适度集中"]⟩
theorem rule_827314f744c9_13 (e : Evidence) :
    review check_827314f744c9_13 e = .unmet ↔ gap check_827314f744c9_13 e :=
  gap_iff check_827314f744c9_13 e
example : tests check_827314f744c9_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
