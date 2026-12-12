import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第十条（节选）　娱乐、健身、文艺演出、集会、网络直播等活动的组织者、参与者应当遵守公共场所管理者有关活动区域、时段、音量等规定，
规定要求核对
-/
def check_f9203c805ef7_10 : Rule := ⟨.provisions, "娱乐、健身、文艺演出、集会、网络直播等活动的组织者、参与者", "遵守", "公共场所管理者有关活动区域、时段、音量等规定", []⟩
theorem rule_f9203c805ef7_10 (e : Evidence) :
    review check_f9203c805ef7_10 e = .unmet ↔ gap check_f9203c805ef7_10 e :=
  gap_iff check_f9203c805ef7_10 e
example : tests check_f9203c805ef7_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第二十一条（节选）　城市绿化工程建设应当符合国家、地方有关标准和规范。
规定要求核对
-/
def check_4ab6886f219c_21 : Rule := ⟨.provisions, "城市绿化工程建设", "符合", "国家、地方有关标准和规范", []⟩
theorem rule_4ab6886f219c_21 (e : Evidence) :
    review check_4ab6886f219c_21 e = .unmet ↔ gap check_4ab6886f219c_21 e :=
  gap_iff check_4ab6886f219c_21 e
example : tests check_4ab6886f219c_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第三条（节选）　电动车管理应当遵循依法规范、保障安全、源头管理、防治结合、分类施策、高效便民的原则。
并列原则核对
-/
def check_c4522fdc9e03_3 : Rule := ⟨.principles, "电动车管理", "遵循", "依法规范", ["保障安全", "源头管理", "防治结合", "分类施策", "高效便民"]⟩
theorem rule_c4522fdc9e03_3 (e : Evidence) :
    review check_c4522fdc9e03_3 e = .unmet ↔ gap check_c4522fdc9e03_3 e :=
  gap_iff check_c4522fdc9e03_3 e
example : tests check_c4522fdc9e03_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
