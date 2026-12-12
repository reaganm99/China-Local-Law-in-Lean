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

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第八条（节选）　居民委员会、村民委员会应当开展依法养犬、文明养犬宣传教育，引导、督促养犬人遵守养犬行为规范，劝阻不文明养犬行为，协调处理养犬纠纷。
村居委员会职责
-/
def check_6b7c0005acd7_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "开展依法养犬、文明养犬宣传教育，引导、督促养犬人遵守养犬行为规范，劝阻不文明养犬行为，协调处理养犬纠纷", false⟩
theorem rule_6b7c0005acd7_8 (xs : List Entry) :
    review check_6b7c0005acd7_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b7c0005acd7_8 x :=
  witness _ _
example : tests check_6b7c0005acd7_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第六条（节选）　任何单位和个人不得要求编纂人员在地方史志文献中做虚假记述。
普遍禁止
-/
def check_8b1025dee55c_6 : Rule := ⟨.publicActors, "任何单位和个人", "要求编纂人员在地方史志文献中做虚假记述", true⟩
theorem rule_8b1025dee55c_6 (xs : List Entry) :
    review check_8b1025dee55c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b1025dee55c_6 x :=
  witness _ _
example : tests check_8b1025dee55c_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第十四条（节选）　任何单位和个人不得擅自移动、故意毁坏界标和警示标志。
普遍禁止
-/
def check_9e3a5f471a41_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、故意毁坏界标和警示标志", true⟩
theorem rule_9e3a5f471a41_14 (xs : List Entry) :
    review check_9e3a5f471a41_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e3a5f471a41_14 x :=
  witness _ _
example : tests check_9e3a5f471a41_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第八条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织作用，协助镇人民政府、街道办事处做好居家养老服务工作，将孝亲敬老纳入村规民约、居民公约，教育引导村民、居民履行家庭赡养与扶养义务。
村居委员会职责
-/
def check_027ede070cb1_8 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织作用，协助镇人民政府、街道办事处做好居家养老服务工作，将孝亲敬老纳入村规民约、居民公约，教育引导村民、居民履行家庭赡养与扶养义务", false⟩
theorem rule_027ede070cb1_8 (xs : List Entry) :
    review check_027ede070cb1_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_027ede070cb1_8 x :=
  witness _ _
example : tests check_027ede070cb1_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第二十条（节选）　任何单位和个人不得随意占用、损坏水土保持设施。
普遍禁止
-/
def check_24f50eb6686a_20 : Rule := ⟨.publicActors, "任何单位和个人", "随意占用、损坏水土保持设施", true⟩
theorem rule_24f50eb6686a_20 (xs : List Entry) :
    review check_24f50eb6686a_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24f50eb6686a_20 x :=
  witness _ _
example : tests check_24f50eb6686a_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第四十五条（节选）　任何单位和个人不得干预或者阻挠火灾事故调查工作。
普遍禁止
-/
def check_7e20130375a1_45 : Rule := ⟨.publicActors, "任何单位和个人", "干预或者阻挠火灾事故调查工作", true⟩
theorem rule_7e20130375a1_45 (xs : List Entry) :
    review check_7e20130375a1_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7e20130375a1_45 x :=
  witness _ _
example : tests check_7e20130375a1_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第二十八条（节选）　任何单位和个人不得为燃气用户指定燃气燃烧器具销售单位和品牌。
普遍禁止
-/
def check_01e3bef050d1_28 : Rule := ⟨.publicActors, "任何单位和个人", "为燃气用户指定燃气燃烧器具销售单位和品牌", true⟩
theorem rule_01e3bef050d1_28 (xs : List Entry) :
    review check_01e3bef050d1_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01e3bef050d1_28 x :=
  witness _ _
example : tests check_01e3bef050d1_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
