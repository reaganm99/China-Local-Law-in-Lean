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

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第二十九条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_58291c31fa99_29 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_58291c31fa99_29 (xs : List Entry) :
    review check_58291c31fa99_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58291c31fa99_29 x :=
  witness _ _
example : tests check_58291c31fa99_29 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照县（市、区）人民政府的要求，协助做好本辖区二次供水管理工作。
乡镇和街道职责
-/
def check_294fc514050a_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（市、区）人民政府的要求，协助做好本辖区二次供水管理工作", false⟩
theorem rule_294fc514050a_5 (xs : List Entry) :
    review check_294fc514050a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_294fc514050a_5 x :=
  witness _ _
example : tests check_294fc514050a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照县（市、区）人民政府和精神文明建设指导委员会的要求，做好本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_e047652abb26_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（市、区）人民政府和精神文明建设指导委员会的要求，做好本辖区文明行为促进工作", false⟩
theorem rule_e047652abb26_5 (xs : List Entry) :
    review check_e047652abb26_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e047652abb26_5 x :=
  witness _ _
example : tests check_e047652abb26_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第三十八条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥。
普遍禁止
-/
def check_4454751c6179_38 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥", true⟩
theorem rule_4454751c6179_38 (xs : List Entry) :
    review check_4454751c6179_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4454751c6179_38 x :=
  witness _ _
example : tests check_4454751c6179_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当依法协助市、县（市、区）人民政府有关部门履行重点单位气象安全管理相关职责。
乡镇和街道职责
-/
def check_bfac67d6177d_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法协助市、县（市、区）人民政府有关部门履行重点单位气象安全管理相关职责", false⟩
theorem rule_bfac67d6177d_3 (xs : List Entry) :
    review check_bfac67d6177d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfac67d6177d_3 x :=
  witness _ _
example : tests check_bfac67d6177d_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当将生活垃圾分类管理纳入基层治理体系，实行网格化管理，负责本辖区生活垃圾分类管理工作，指导村（居）民委员会做好生活垃圾分类相关工作。
乡镇和街道职责
-/
def check_470d261d03ac_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将生活垃圾分类管理纳入基层治理体系，实行网格化管理，负责本辖区生活垃圾分类管理工作，指导村（居）民委员会做好生活垃圾分类相关工作", false⟩
theorem rule_470d261d03ac_4 (xs : List Entry) :
    review check_470d261d03ac_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_470d261d03ac_4 x :=
  witness _ _
example : tests check_470d261d03ac_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第十二条（节选）　任何单位和个人不得擅自移动或者破坏红碱淖保护区的界标和保护设施。
普遍禁止
-/
def check_78dccac06942_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏红碱淖保护区的界标和保护设施", true⟩
theorem rule_78dccac06942_12 (xs : List Entry) :
    review check_78dccac06942_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78dccac06942_12 x :=
  witness _ _
example : tests check_78dccac06942_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第十二条（节选）　任何单位或者个人不得擅自移动或者损毁保护标志和界碑。
普遍禁止
-/
def check_e57a31b82af3_12 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自移动或者损毁保护标志和界碑", true⟩
theorem rule_e57a31b82af3_12 (xs : List Entry) :
    review check_e57a31b82af3_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e57a31b82af3_12 x :=
  witness _ _
example : tests check_e57a31b82af3_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区节约用水相关工作。
乡镇和街道职责
-/
def check_749cf656eb43_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区节约用水相关工作", false⟩
theorem rule_749cf656eb43_4 (xs : List Entry) :
    review check_749cf656eb43_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_749cf656eb43_4 x :=
  witness _ _
example : tests check_749cf656eb43_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在职责范围内做好陕北民歌保护传承发展相关工作。
乡镇和街道职责
-/
def check_ec45eede29ec_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在职责范围内做好陕北民歌保护传承发展相关工作", false⟩
theorem rule_ec45eede29ec_4 (xs : List Entry) :
    review check_ec45eede29ec_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ec45eede29ec_4 x :=
  witness _ _
example : tests check_ec45eede29ec_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
