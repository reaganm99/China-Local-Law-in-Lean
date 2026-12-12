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

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第三条（节选）　各级人民政府及其部门应当按照各自职责，落实优化营商环境法律法规和政策规定，并结合实际，在法治框架内积极探索优化营商环境的具体举措。
各级职责
-/
def check_b9ee649dd88f_3 : Rule := ⟨.localLevels, "各级人民政府及其部门", "按照各自职责，落实优化营商环境法律法规和政策规定，并结合实际，在法治框架内积极探索优化营商环境的具体举措", false⟩
theorem rule_b9ee649dd88f_3 (xs : List Entry) :
    review check_b9ee649dd88f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9ee649dd88f_3 x :=
  witness _ _
example : tests check_b9ee649dd88f_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第八条（节选）　任何单位和个人不得占用供热专业规划确定的热源以及其他供热设施的建设用地。
普遍禁止
-/
def check_9ebeece0cf03_8 : Rule := ⟨.publicActors, "任何单位和个人", "占用供热专业规划确定的热源以及其他供热设施的建设用地", true⟩
theorem rule_9ebeece0cf03_8 (xs : List Entry) :
    review check_9ebeece0cf03_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ebeece0cf03_8 x :=
  witness _ _
example : tests check_9ebeece0cf03_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第六条（节选）　各级人民政府应当依法提供基本公共体育服务，保障公民参加全民健身活动的权利，并为未成年人、妇女、老年人、残疾人等安全参加全民健身活动提供便利和保障。
各级职责
-/
def check_ee8c890a4a03_6 : Rule := ⟨.localLevels, "各级人民政府", "依法提供基本公共体育服务，保障公民参加全民健身活动的权利，并为未成年人、妇女、老年人、残疾人等安全参加全民健身活动提供便利和保障", false⟩
theorem rule_ee8c890a4a03_6 (xs : List Entry) :
    review check_ee8c890a4a03_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee8c890a4a03_6 x :=
  witness _ _
example : tests check_ee8c890a4a03_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第三十条（节选）　居民委员会、村民委员会应当根据居民、村民的健身需求，开展经常性的全民健身活动，引导其科学、文明健身。
村居委员会职责
-/
def check_ee8c890a4a03_30 : Rule := ⟨.committees, "居民委员会、村民委员会", "根据居民、村民的健身需求，开展经常性的全民健身活动，引导其科学、文明健身", false⟩
theorem rule_ee8c890a4a03_30 (xs : List Entry) :
    review check_ee8c890a4a03_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee8c890a4a03_30 x :=
  witness _ _
example : tests check_ee8c890a4a03_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第三条（节选）　村（居）民委员会应当协助做好相关养老服务工作。
村居委员会职责
-/
def check_ad080f2d3d6f_3 : Rule := ⟨.committees, "村（居）民委员会", "协助做好相关养老服务工作", false⟩
theorem rule_ad080f2d3d6f_3 (xs : List Entry) :
    review check_ad080f2d3d6f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad080f2d3d6f_3 x :=
  witness _ _
example : tests check_ad080f2d3d6f_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第四十六条（节选）　任何组织或者个人不得干预评估活动和评估结果。
普遍禁止
-/
def check_a5073362bb07_46 : Rule := ⟨.publicActors, "任何组织或者个人", "干预评估活动和评估结果", true⟩
theorem rule_a5073362bb07_46 (xs : List Entry) :
    review check_a5073362bb07_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5073362bb07_46 x :=
  witness _ _
example : tests check_a5073362bb07_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第四条（节选）　任何单位和个人不得利用公有房产危害公共利益，损害他人合法权益。
普遍禁止
-/
def check_4b8f453a6c21_4 : Rule := ⟨.publicActors, "任何单位和个人", "利用公有房产危害公共利益，损害他人合法权益", true⟩
theorem rule_4b8f453a6c21_4 (xs : List Entry) :
    review check_4b8f453a6c21_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b8f453a6c21_4 x :=
  witness _ _
example : tests check_4b8f453a6c21_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第四条（节选）　居民委员会、村民委员会应当协助做好城市管理综合行政执法有关工作。
村居委员会职责
-/
def check_606dcbaa7d03_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好城市管理综合行政执法有关工作", false⟩
theorem rule_606dcbaa7d03_4 (xs : List Entry) :
    review check_606dcbaa7d03_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_606dcbaa7d03_4 x :=
  witness _ _
example : tests check_606dcbaa7d03_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十九条（节选）　任何组织和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_f8e0212388ad_49 : Rule := ⟨.publicActors, "任何组织和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_f8e0212388ad_49 (xs : List Entry) :
    review check_f8e0212388ad_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8e0212388ad_49 x :=
  witness _ _
example : tests check_f8e0212388ad_49 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第五条（节选）　各级人民政府应当加强安全生产基础设施建设和安全生产监管能力建设，所需经费列入本级财政预算。
各级职责
-/
def check_95956739203e_5 : Rule := ⟨.localLevels, "各级人民政府", "加强安全生产基础设施建设和安全生产监管能力建设，所需经费列入本级财政预算", false⟩
theorem rule_95956739203e_5 (xs : List Entry) :
    review check_95956739203e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95956739203e_5 x :=
  witness _ _
example : tests check_95956739203e_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第六条（节选）　居民委员会、村民委员会应当协助人民政府或者街道办事处，做好妇女权益保障工作。
村居委员会职责
-/
def check_aecad8dee743_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助人民政府或者街道办事处，做好妇女权益保障工作", false⟩
theorem rule_aecad8dee743_6 (xs : List Entry) :
    review check_aecad8dee743_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aecad8dee743_6 x :=
  witness _ _
example : tests check_aecad8dee743_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第二十七条（节选）　任何组织和个人不得侵害妇女依法享有的财产权益。
普遍禁止
-/
def check_aecad8dee743_27 : Rule := ⟨.publicActors, "任何组织和个人", "侵害妇女依法享有的财产权益", true⟩
theorem rule_aecad8dee743_27 (xs : List Entry) :
    review check_aecad8dee743_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aecad8dee743_27 x :=
  witness _ _
example : tests check_aecad8dee743_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第三十八条（节选）　各级人民政府应当将家庭暴力的预防和制止纳入社会治安综合治理范围。
各级职责
-/
def check_aecad8dee743_38 : Rule := ⟨.localLevels, "各级人民政府", "将家庭暴力的预防和制止纳入社会治安综合治理范围", false⟩
theorem rule_aecad8dee743_38 (xs : List Entry) :
    review check_aecad8dee743_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aecad8dee743_38 x :=
  witness _ _
example : tests check_aecad8dee743_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第五条（节选）　各级人民政府和其他国家机关应当依法维护教师的合法权益,保障教师正常的生活和教育教学活动。
各级职责
-/
def check_95d79d4d917f_5 : Rule := ⟨.localLevels, "各级人民政府和其他国家机关", "依法维护教师的合法权益,保障教师正常的生活和教育教学活动", false⟩
theorem rule_95d79d4d917f_5 (xs : List Entry) :
    review check_95d79d4d917f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95d79d4d917f_5 x :=
  witness _ _
example : tests check_95d79d4d917f_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第十二条（节选）　各级人民政府应当采取措施，逐步完善社区卫生服务体系，鼓励社会力量设立社区卫生服务机构。
各级职责
-/
def check_18ac2ae92b39_12 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，逐步完善社区卫生服务体系，鼓励社会力量设立社区卫生服务机构", false⟩
theorem rule_18ac2ae92b39_12 (xs : List Entry) :
    review check_18ac2ae92b39_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18ac2ae92b39_12 x :=
  witness _ _
example : tests check_18ac2ae92b39_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第四十八条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_eabe4aa2086b_48 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_eabe4aa2086b_48 (xs : List Entry) :
    review check_eabe4aa2086b_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eabe4aa2086b_48 x :=
  witness _ _
example : tests check_eabe4aa2086b_48 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第五十三条（节选）　任何单位和个人不得擅自销售、使用、处置未经无害化处理的粪便。
普遍禁止
-/
def check_eabe4aa2086b_53 : Rule := ⟨.publicActors, "任何单位和个人", "擅自销售、使用、处置未经无害化处理的粪便", true⟩
theorem rule_eabe4aa2086b_53 (xs : List Entry) :
    review check_eabe4aa2086b_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eabe4aa2086b_53 x :=
  witness _ _
example : tests check_eabe4aa2086b_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为宣传和引导，协助相关单位开展文明行为促进工作。
村居委员会职责
-/
def check_4d9f38e8a458_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传和引导，协助相关单位开展文明行为促进工作", false⟩
theorem rule_4d9f38e8a458_5 (xs : List Entry) :
    review check_4d9f38e8a458_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d9f38e8a458_5 x :=
  witness _ _
example : tests check_4d9f38e8a458_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第二条（节选）　任何组织和个人不得歧视残疾人。
普遍禁止
-/
def check_99d386e0fb91_2 : Rule := ⟨.publicActors, "任何组织和个人", "歧视残疾人", true⟩
theorem rule_99d386e0fb91_2 (xs : List Entry) :
    review check_99d386e0fb91_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_99d386e0fb91_2 x :=
  witness _ _
example : tests check_99d386e0fb91_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第六条（节选）　居民委员会、村民委员会应当在当地人民政府以及有关部门的指导下，协助做好气象灾害防御的宣传动员、应急演练、信息传递、灾情报告等工作。
村居委员会职责
-/
def check_b8060134f688_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "在当地人民政府以及有关部门的指导下，协助做好气象灾害防御的宣传动员、应急演练、信息传递、灾情报告等工作", false⟩
theorem rule_b8060134f688_6 (xs : List Entry) :
    review check_b8060134f688_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8060134f688_6 x :=
  witness _ _
example : tests check_b8060134f688_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第十七条（节选）　各级人民政府、有关部门应当健全完善农村和农业气象灾害防御设施，加强抗旱排涝工程建设和防灾物资储备，开展农业气象防灾减灾科普宣讲和技术培训，提高农村和农业气象灾害防御能力。
各级职责
-/
def check_b8060134f688_17 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "健全完善农村和农业气象灾害防御设施，加强抗旱排涝工程建设和防灾物资储备，开展农业气象防灾减灾科普宣讲和技术培训，提高农村和农业气象灾害防御能力", false⟩
theorem rule_b8060134f688_17 (xs : List Entry) :
    review check_b8060134f688_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8060134f688_17 x :=
  witness _ _
example : tests check_b8060134f688_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三十二条（节选）　任何单位和个人不得伪造、变造、冒用、转让、涂改、出租无公害水产品产地认定证书、产品认证证书和标志。
普遍禁止
-/
def check_0072a0012f50_32 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、冒用、转让、涂改、出租无公害水产品产地认定证书、产品认证证书和标志", true⟩
theorem rule_0072a0012f50_32 (xs : List Entry) :
    review check_0072a0012f50_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0072a0012f50_32 x :=
  witness _ _
example : tests check_0072a0012f50_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第十条（节选）　任何单位和个人不得阻挠依法进行的燃气工程项目施工。
普遍禁止
-/
def check_802428894222_10 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠依法进行的燃气工程项目施工", true⟩
theorem rule_802428894222_10 (xs : List Entry) :
    review check_802428894222_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_802428894222_10 x :=
  witness _ _
example : tests check_802428894222_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第二十八条（节选）　居（村）民委员会应当派代表列席会议。
村居委员会职责
-/
def check_8eaa158c8689_28 : Rule := ⟨.committees, "居（村）民委员会", "派代表列席会议", false⟩
theorem rule_8eaa158c8689_28 (xs : List Entry) :
    review check_8eaa158c8689_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8eaa158c8689_28 x :=
  witness _ _
example : tests check_8eaa158c8689_28 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第四十条（节选）　任何单位和个人不得编造、传播有关突发事件事态发展或者应急处置工作的虚假信息。
普遍禁止
-/
def check_4cd48f082797_40 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关突发事件事态发展或者应急处置工作的虚假信息", true⟩
theorem rule_4cd48f082797_40 (xs : List Entry) :
    review check_4cd48f082797_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cd48f082797_40 x :=
  witness _ _
example : tests check_4cd48f082797_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第三十五条（节选）　任何单位和个人不得扣取、截留学生实习报酬、补贴。
普遍禁止
-/
def check_7b4a8b7eb0a5_35 : Rule := ⟨.publicActors, "任何单位和个人", "扣取、截留学生实习报酬、补贴", true⟩
theorem rule_7b4a8b7eb0a5_35 (xs : List Entry) :
    review check_7b4a8b7eb0a5_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b4a8b7eb0a5_35 x :=
  witness _ _
example : tests check_7b4a8b7eb0a5_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第三十四条（节选）　任何单位和个人不得损毁或者擅自移动边界标志。
普遍禁止
-/
def check_b80a31a8a63a_34 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者擅自移动边界标志", true⟩
theorem rule_b80a31a8a63a_34 (xs : List Entry) :
    review check_b80a31a8a63a_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b80a31a8a63a_34 x :=
  witness _ _
example : tests check_b80a31a8a63a_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第十四条（节选）　任何单位和个人不得压制和打击报复检举人、控告人。
普遍禁止
-/
def check_b6efe121ab1a_14 : Rule := ⟨.publicActors, "任何单位和个人", "压制和打击报复检举人、控告人", true⟩
theorem rule_b6efe121ab1a_14 (xs : List Entry) :
    review check_b6efe121ab1a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b6efe121ab1a_14 x :=
  witness _ _
example : tests check_b6efe121ab1a_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三条（节选）　各级人民政府应当按照有关规定将饮用水水源保护工作纳入河长、湖长职责范围。
各级职责
-/
def check_018cd44129b4_3 : Rule := ⟨.localLevels, "各级人民政府", "按照有关规定将饮用水水源保护工作纳入河长、湖长职责范围", false⟩
theorem rule_018cd44129b4_3 (xs : List Entry) :
    review check_018cd44129b4_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_018cd44129b4_3 x :=
  witness _ _
example : tests check_018cd44129b4_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第七条（节选）　村民委员会、居民委员会应当协助各级人民政府和有关部门做好饮用水水源保护工作。
村居委员会职责
-/
def check_018cd44129b4_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助各级人民政府和有关部门做好饮用水水源保护工作", false⟩
theorem rule_018cd44129b4_7 (xs : List Entry) :
    review check_018cd44129b4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_018cd44129b4_7 x :=
  witness _ _
example : tests check_018cd44129b4_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
