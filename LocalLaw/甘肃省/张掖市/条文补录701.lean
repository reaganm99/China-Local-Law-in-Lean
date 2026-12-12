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

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第十一条（节选）　任何单位和个人不得擅自移动、变更碑石、界标。
普遍禁止
-/
def check_b7e42252e9a9_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、变更碑石、界标", true⟩
theorem rule_b7e42252e9a9_11 (xs : List Entry) :
    review check_b7e42252e9a9_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7e42252e9a9_11 x :=
  witness _ _
example : tests check_b7e42252e9a9_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第二十九条（节选）　各级人民政府和市、县（区）人民政府有关部门应当推进城乡基本养老服务均等发展，统筹建设乡村养老服务设施，为农村老年人提供多层次、多元化综合养老服务。
各级职责
-/
def check_93011bd100b7_29 : Rule := ⟨.localLevels, "各级人民政府和市、县（区）人民政府有关部门", "推进城乡基本养老服务均等发展，统筹建设乡村养老服务设施，为农村老年人提供多层次、多元化综合养老服务", false⟩
theorem rule_93011bd100b7_29 (xs : List Entry) :
    review check_93011bd100b7_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93011bd100b7_29 x :=
  witness _ _
example : tests check_93011bd100b7_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第三十条（节选）　各级人民政府和市、县（区）人民政府有关部门应当提高管理服务水平，落实农村基本养老保险、基本医疗保险、最低生活保障等制度，加强对留守儿童、妇女、老年人等群体的关心关爱。
各级职责
-/
def check_93011bd100b7_30 : Rule := ⟨.localLevels, "各级人民政府和市、县（区）人民政府有关部门", "提高管理服务水平，落实农村基本养老保险、基本医疗保险、最低生活保障等制度，加强对留守儿童、妇女、老年人等群体的关心关爱", false⟩
theorem rule_93011bd100b7_30 (xs : List Entry) :
    review check_93011bd100b7_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93011bd100b7_30 x :=
  witness _ _
example : tests check_93011bd100b7_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责，做好本辖区城市绿化工作。
乡镇和街道职责
-/
def check_5a6c76bd6ca1_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责，做好本辖区城市绿化工作", false⟩
theorem rule_5a6c76bd6ca1_4 (xs : List Entry) :
    review check_5a6c76bd6ca1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a6c76bd6ca1_4 x :=
  witness _ _
example : tests check_5a6c76bd6ca1_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第十二条（节选）　任何单位和个人不得生产、进口、销售、使用不符合大气污染防治标准或者要求的锅炉。
普遍禁止
-/
def check_6f8457095d3f_12 : Rule := ⟨.publicActors, "任何单位和个人", "生产、进口、销售、使用不符合大气污染防治标准或者要求的锅炉", true⟩
theorem rule_6f8457095d3f_12 (xs : List Entry) :
    review check_6f8457095d3f_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f8457095d3f_12 x :=
  witness _ _
example : tests check_6f8457095d3f_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第三十四条（节选）　任何单位和个人不得随意弃置、掩埋或者焚烧废旧农膜。
普遍禁止
-/
def check_6f8457095d3f_34 : Rule := ⟨.publicActors, "任何单位和个人", "随意弃置、掩埋或者焚烧废旧农膜", true⟩
theorem rule_6f8457095d3f_34 (xs : List Entry) :
    review check_6f8457095d3f_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f8457095d3f_34 x :=
  witness _ _
example : tests check_6f8457095d3f_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第四十二条（节选）　乡（镇）人民政府、街道办事处应当指定民间祭祀地点，提供环保焚烧容器，引导公民集中焚烧祭祀品，并及时组织清扫。
乡镇和街道职责
-/
def check_6f8457095d3f_42 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指定民间祭祀地点，提供环保焚烧容器，引导公民集中焚烧祭祀品，并及时组织清扫", false⟩
theorem rule_6f8457095d3f_42 (xs : List Entry) :
    review check_6f8457095d3f_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f8457095d3f_42 x :=
  witness _ _
example : tests check_6f8457095d3f_42 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第四条（节选）　村（居）民委员会应当发挥基层群众性自治组织作用，依法开展文明行为促进工作。
村居委员会职责
-/
def check_f91168fe104d_4 : Rule := ⟨.committees, "村（居）民委员会", "发挥基层群众性自治组织作用，依法开展文明行为促进工作", false⟩
theorem rule_f91168fe104d_4 (xs : List Entry) :
    review check_f91168fe104d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f91168fe104d_4 x :=
  witness _ _
example : tests check_f91168fe104d_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配合做好社会信用体系建设相关工作。
乡镇和街道职责
-/
def check_409d5a319aa2_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合做好社会信用体系建设相关工作", false⟩
theorem rule_409d5a319aa2_5 (xs : List Entry) :
    review check_409d5a319aa2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_409d5a319aa2_5 x :=
  witness _ _
example : tests check_409d5a319aa2_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
