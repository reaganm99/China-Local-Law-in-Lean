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

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第二十四条（节选）　任何单位和个人不得擅自在中小学校、幼儿园围墙上倚建各种建筑物、构筑物及其他设施。
普遍禁止
-/
def check_190ef75e96d2_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在中小学校、幼儿园围墙上倚建各种建筑物、构筑物及其他设施", true⟩
theorem rule_190ef75e96d2_24 (xs : List Entry) :
    review check_190ef75e96d2_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_190ef75e96d2_24 x :=
  witness _ _
example : tests check_190ef75e96d2_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好公共停车场规划、建设、使用和管理工作。
乡镇和街道职责
-/
def check_076b07001083_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好公共停车场规划、建设、使用和管理工作", false⟩
theorem rule_076b07001083_4 (xs : List Entry) :
    review check_076b07001083_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_076b07001083_4 x :=
  witness _ _
example : tests check_076b07001083_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第三十条（节选）　各级人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理。
各级职责
-/
def check_3c1549533e0f_30 : Rule := ⟨.localLevels, "各级人民政府", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理", false⟩
theorem rule_3c1549533e0f_30 (xs : List Entry) :
    review check_3c1549533e0f_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3c1549533e0f_30 x :=
  witness _ _
example : tests check_3c1549533e0f_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当会同相关单位定期开展居民住宅区消防安全检查，督促消防安全职责落实及火灾隐患整改。
乡镇和街道职责
-/
def check_70fb1203820c_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "会同相关单位定期开展居民住宅区消防安全检查，督促消防安全职责落实及火灾隐患整改", false⟩
theorem rule_70fb1203820c_34 (xs : List Entry) :
    review check_70fb1203820c_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70fb1203820c_34 x :=
  witness _ _
example : tests check_70fb1203820c_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第五条（节选）　村（居）民委员会应当加强对文明行为的宣传、教育和引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_8f3d0a0a6e65_5 : Rule := ⟨.committees, "村（居）民委员会", "加强对文明行为的宣传、教育和引导，协助做好文明行为促进工作", false⟩
theorem rule_8f3d0a0a6e65_5 (xs : List Entry) :
    review check_8f3d0a0a6e65_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8f3d0a0a6e65_5 x :=
  witness _ _
example : tests check_8f3d0a0a6e65_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内河湖保护与管理的相关工作。
乡镇和街道职责
-/
def check_3ecf2e2ebba4_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内河湖保护与管理的相关工作", false⟩
theorem rule_3ecf2e2ebba4_4 (xs : List Entry) :
    review check_3ecf2e2ebba4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ecf2e2ebba4_4 x :=
  witness _ _
example : tests check_3ecf2e2ebba4_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第十二条（节选）　任何单位和个人不得毁坏、拆除列入水文化专项保护名录中的古河道以及桥、闸等水利工程建（构）筑物和遗址。
普遍禁止
-/
def check_3ecf2e2ebba4_12 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏、拆除列入水文化专项保护名录中的古河道以及桥、闸等水利工程建（构）筑物和遗址", true⟩
theorem rule_3ecf2e2ebba4_12 (xs : List Entry) :
    review check_3ecf2e2ebba4_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ecf2e2ebba4_12 x :=
  witness _ _
example : tests check_3ecf2e2ebba4_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十四条（节选）　任何单位和个人不得向河湖排放未经处理或者经处理未达到规定标准的污水。
普遍禁止
-/
def check_3ecf2e2ebba4_24 : Rule := ⟨.publicActors, "任何单位和个人", "向河湖排放未经处理或者经处理未达到规定标准的污水", true⟩
theorem rule_3ecf2e2ebba4_24 (xs : List Entry) :
    review check_3ecf2e2ebba4_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ecf2e2ebba4_24 x :=
  witness _ _
example : tests check_3ecf2e2ebba4_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十一条（节选）　任何单位和个人都应当遵守国家和省依法划定的生态保护红线。
普遍义务
-/
def check_1626f539fee1_11 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守国家和省依法划定的生态保护红线", false⟩
theorem rule_1626f539fee1_11 (xs : List Entry) :
    review check_1626f539fee1_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1626f539fee1_11 x :=
  witness _ _
example : tests check_1626f539fee1_11 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三十九条（节选）　各级人民政府应当引导和鼓励相关单位、个人开展可再生资源综合利用。
各级职责
-/
def check_1626f539fee1_39 : Rule := ⟨.localLevels, "各级人民政府", "引导和鼓励相关单位、个人开展可再生资源综合利用", false⟩
theorem rule_1626f539fee1_39 (xs : List Entry) :
    review check_1626f539fee1_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1626f539fee1_39 x :=
  witness _ _
example : tests check_1626f539fee1_39 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合、协助做好电梯安全监督管理相关工作。
乡镇和街道职责
-/
def check_21708708c562_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合、协助做好电梯安全监督管理相关工作", false⟩
theorem rule_21708708c562_4 (xs : List Entry) :
    review check_21708708c562_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21708708c562_4 x :=
  witness _ _
example : tests check_21708708c562_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当按照各自职责做好本辖区白河水系水环境保护的相关工作。
乡镇和街道职责
-/
def check_041fa2996583_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照各自职责做好本辖区白河水系水环境保护的相关工作", false⟩
theorem rule_041fa2996583_7 (xs : List Entry) :
    review check_041fa2996583_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_041fa2996583_7 x :=
  witness _ _
example : tests check_041fa2996583_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第二十条（节选）　任何单位和个人不得破坏、损毁或者擅自改动水环境监测设施。
普遍禁止
-/
def check_041fa2996583_20 : Rule := ⟨.publicActors, "任何单位和个人", "破坏、损毁或者擅自改动水环境监测设施", true⟩
theorem rule_041fa2996583_20 (xs : List Entry) :
    review check_041fa2996583_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_041fa2996583_20 x :=
  witness _ _
example : tests check_041fa2996583_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
