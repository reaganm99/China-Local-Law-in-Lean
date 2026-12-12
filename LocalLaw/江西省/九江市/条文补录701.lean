import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合上级人民政府和有关部门做好本行政区域（辖区）内历史建筑的保护工作。
乡镇和街道职责
-/
def check_7f35c026810a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合上级人民政府和有关部门做好本行政区域（辖区）内历史建筑的保护工作", false⟩
theorem rule_7f35c026810a_4 (xs : List Entry) :
    review check_7f35c026810a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f35c026810a_4 x :=
  witness _ _
example : tests check_7f35c026810a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当依法做好辖区内固体废物污染环境防治工作。
乡镇和街道职责
-/
def check_d6def982a399_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好辖区内固体废物污染环境防治工作", false⟩
theorem rule_d6def982a399_3 (xs : List Entry) :
    review check_d6def982a399_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6def982a399_3 x :=
  witness _ _
example : tests check_d6def982a399_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《九江市城区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当在县（市、区）人民政府（管委会）及有关部门的指导下，根据本地区实际，组织开展烟花爆竹燃放管理工作。
乡镇和街道职责
-/
def check_b46401139f2b_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在县（市、区）人民政府（管委会）及有关部门的指导下，根据本地区实际，组织开展烟花爆竹燃放管理工作", false⟩
theorem rule_b46401139f2b_6 (xs : List Entry) :
    review check_b46401139f2b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b46401139f2b_6 x :=
  witness _ _
example : tests check_b46401139f2b_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第四十三条（节选）　任何单位和个人不得擅自改变、移动、破坏、拆除灯光照明设施。
普遍禁止
-/
def check_61f000019b6e_43 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变、移动、破坏、拆除灯光照明设施", true⟩
theorem rule_61f000019b6e_43 (xs : List Entry) :
    review check_61f000019b6e_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61f000019b6e_43 x :=
  witness _ _
example : tests check_61f000019b6e_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当加强对辖区内城市湖泊的保护，及时发现、制止并向有关部门报告填占、污染等侵害城市湖泊的违法行为。
乡镇和街道职责
-/
def check_a29c84314523_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对辖区内城市湖泊的保护，及时发现、制止并向有关部门报告填占、污染等侵害城市湖泊的违法行为", false⟩
theorem rule_a29c84314523_4 (xs : List Entry) :
    review check_a29c84314523_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a29c84314523_4 x :=
  witness _ _
example : tests check_a29c84314523_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当加强对城市道路通行相关管理事项的组织协调和指导监督。
乡镇和街道职责
-/
def check_b8255bb92e67_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对城市道路通行相关管理事项的组织协调和指导监督", false⟩
theorem rule_b8255bb92e67_3 (xs : List Entry) :
    review check_b8255bb92e67_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8255bb92e67_3 x :=
  witness _ _
example : tests check_b8255bb92e67_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照市、县（市、区）精神文明建设指导委员会的统筹部署，做好本行政区域（辖区）内的文明行为的宣传、落实等工作。
乡镇和街道职责
-/
def check_d3719e2a9378_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照市、县（市、区）精神文明建设指导委员会的统筹部署，做好本行政区域（辖区）内的文明行为的宣传、落实等工作", false⟩
theorem rule_d3719e2a9378_4 (xs : List Entry) :
    review check_d3719e2a9378_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3719e2a9378_4 x :=
  witness _ _
example : tests check_d3719e2a9378_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当明确水利工程管理工作机构，确定专门管理人员，落实管理工作职责。
乡镇和街道职责
-/
def check_100dfc0d8cc8_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确水利工程管理工作机构，确定专门管理人员，落实管理工作职责", false⟩
theorem rule_100dfc0d8cc8_6 (xs : List Entry) :
    review check_100dfc0d8cc8_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_100dfc0d8cc8_6 x :=
  witness _ _
example : tests check_100dfc0d8cc8_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第四条（节选）　居（村）民委员会应当协助街道办事处、乡镇人民政府依法开展物业管理的相关工作。
村居委员会职责
-/
def check_5bcb7bb5ae93_4 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡镇人民政府依法开展物业管理的相关工作", false⟩
theorem rule_5bcb7bb5ae93_4 (xs : List Entry) :
    review check_5bcb7bb5ae93_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5bcb7bb5ae93_4 x :=
  witness _ _
example : tests check_5bcb7bb5ae93_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
