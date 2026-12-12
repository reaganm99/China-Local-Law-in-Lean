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

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第四十一条（节选）　任何单位和个人不得向处于免费或者免费时段的道路停车位停放者收取费用。
普遍禁止
-/
def check_22daafd5699d_41 : Rule := ⟨.publicActors, "任何单位和个人", "向处于免费或者免费时段的道路停车位停放者收取费用", true⟩
theorem rule_22daafd5699d_41 (xs : List Entry) :
    review check_22daafd5699d_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22daafd5699d_41 x :=
  witness _ _
example : tests check_22daafd5699d_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助市、县（市、区）人民政府及其有关部门做好全域旅游的资源保护利用、产业发展、环境保护、安全监管、秩序维护、纠纷处理、宣传推广等工作。
乡镇和街道职责
-/
def check_3a54d505a63c_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助市、县（市、区）人民政府及其有关部门做好全域旅游的资源保护利用、产业发展、环境保护、安全监管、秩序维护、纠纷处理、宣传推广等工作", false⟩
theorem rule_3a54d505a63c_4 (xs : List Entry) :
    review check_3a54d505a63c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a54d505a63c_4 x :=
  witness _ _
example : tests check_3a54d505a63c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第三十一条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志牌。
普遍禁止
-/
def check_341b2698eb44_31 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志牌", true⟩
theorem rule_341b2698eb44_31 (xs : List Entry) :
    review check_341b2698eb44_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_341b2698eb44_31 x :=
  witness _ _
example : tests check_341b2698eb44_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第三十二条（节选）　任何单位、个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_341b2698eb44_32 : Rule := ⟨.publicActors, "任何单位、个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_341b2698eb44_32 (xs : List Entry) :
    review check_341b2698eb44_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_341b2698eb44_32 x :=
  witness _ _
example : tests check_341b2698eb44_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当划定城乡容貌和环境卫生责任区，并与责任人签订责任书，明确城乡容貌和环境卫生责任范围和义务。
乡镇和街道职责
-/
def check_51533e75f860_11 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "划定城乡容貌和环境卫生责任区，并与责任人签订责任书，明确城乡容貌和环境卫生责任范围和义务", false⟩
theorem rule_51533e75f860_11 (xs : List Entry) :
    review check_51533e75f860_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51533e75f860_11 x :=
  witness _ _
example : tests check_51533e75f860_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第四十八条（节选）　各级人民政府应当建立多元化的投资融资机制，鼓励公民、法人或者其他组织投资建设城乡容貌和环境卫生设施。
各级职责
-/
def check_51533e75f860_48 : Rule := ⟨.localLevels, "各级人民政府", "建立多元化的投资融资机制，鼓励公民、法人或者其他组织投资建设城乡容貌和环境卫生设施", false⟩
theorem rule_51533e75f860_48 (xs : List Entry) :
    review check_51533e75f860_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51533e75f860_48 x :=
  witness _ _
example : tests check_51533e75f860_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第三条（节选）　村（居）民委员会应当协助有关主管部门开展扬尘污染防治管理工作，发现违法行为及时劝阻并向有关部门报告。
村居委员会职责
-/
def check_24ad716a342c_3 : Rule := ⟨.committees, "村（居）民委员会", "协助有关主管部门开展扬尘污染防治管理工作，发现违法行为及时劝阻并向有关部门报告", false⟩
theorem rule_24ad716a342c_3 (xs : List Entry) :
    review check_24ad716a342c_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24ad716a342c_3 x :=
  witness _ _
example : tests check_24ad716a342c_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第十四条（节选）　任何单位和个人不得损坏、擅自移动边界标识和保护标识。
普遍禁止
-/
def check_7ffb79c0b015_14 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、擅自移动边界标识和保护标识", true⟩
theorem rule_7ffb79c0b015_14 (xs : List Entry) :
    review check_7ffb79c0b015_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ffb79c0b015_14 x :=
  witness _ _
example : tests check_7ffb79c0b015_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当指定人员，负责开展本辖区内的爱国卫生工作。
乡镇和街道职责
-/
def check_5c3f6b84805c_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指定人员，负责开展本辖区内的爱国卫生工作", false⟩
theorem rule_5c3f6b84805c_7 (xs : List Entry) :
    review check_5c3f6b84805c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c3f6b84805c_7 x :=
  witness _ _
example : tests check_5c3f6b84805c_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第四条（节选）　居民委员会、村民委员会应当协助政府相关部门对居住区噪声污染防治实施监督管理，调解邻里之间因噪声产生的纠纷。
村居委员会职责
-/
def check_19822b9404c3_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助政府相关部门对居住区噪声污染防治实施监督管理，调解邻里之间因噪声产生的纠纷", false⟩
theorem rule_19822b9404c3_4 (xs : List Entry) :
    review check_19822b9404c3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19822b9404c3_4 x :=
  witness _ _
example : tests check_19822b9404c3_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当根据规划以及合理布局、方便群众的原则，综合考虑城乡容貌、交通等因素，在听取周边经营者、村（居）民代表的意见后合理设置公共信息栏，并负责日常管理。
乡镇和街道职责
-/
def check_cdbf14db2846_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据规划以及合理布局、方便群众的原则，综合考虑城乡容貌、交通等因素，在听取周边经营者、村（居）民代表的意见后合理设置公共信息栏，并负责日常管理", false⟩
theorem rule_cdbf14db2846_4 (xs : List Entry) :
    review check_cdbf14db2846_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cdbf14db2846_4 x :=
  witness _ _
example : tests check_cdbf14db2846_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第十六条（节选）　任何单位和个人不得破坏或者擅自移动保护标志。
普遍禁止
-/
def check_849bde8cc364_16 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自移动保护标志", true⟩
theorem rule_849bde8cc364_16 (xs : List Entry) :
    review check_849bde8cc364_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_849bde8cc364_16 x :=
  witness _ _
example : tests check_849bde8cc364_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
