import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第二十条（节选）　应当遵守法律、法规的规定，
规定要求核对
-/
def check_88088082a1b0_20 : Rule := ⟨.provisions, "", "遵守", "法律、法规的规定", []⟩
theorem rule_88088082a1b0_20 (e : Evidence) :
    review check_88088082a1b0_20 e = .unmet ↔ gap check_88088082a1b0_20 e :=
  gap_iff check_88088082a1b0_20 e
example : tests check_88088082a1b0_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第十三条（节选）　城市中的建（构）筑物和设施，应当符合国家规定的城市容貌标准和本行政区域城市容貌标准。
标准规范核对
-/
def check_d944cdefc289_13 : Rule := ⟨.technical, "城市中的建（构）筑物和设施，", "符合", "国家规定的城市容貌标准和本行政区域城市容貌标准", []⟩
theorem rule_d944cdefc289_13 (e : Evidence) :
    review check_d944cdefc289_13 e = .unmet ↔ gap check_d944cdefc289_13 e :=
  gap_iff check_d944cdefc289_13 e
example : tests check_d944cdefc289_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第九条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
规定要求核对
-/
def check_b8e60fc5a8aa_9 : Rule := ⟨.provisions, "各类建（构）筑物、场所和设施安装雷电防护装置", "符合", "国家有关防雷标准的规定", []⟩
theorem rule_b8e60fc5a8aa_9 (e : Evidence) :
    review check_b8e60fc5a8aa_9 e = .unmet ↔ gap check_b8e60fc5a8aa_9 e :=
  gap_iff check_b8e60fc5a8aa_9 e
example : tests check_b8e60fc5a8aa_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
