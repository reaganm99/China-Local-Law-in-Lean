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

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第七条（节选）　居民委员会、村民委员会应当予以协助和配合。
村居委员会职责
-/
def check_95f0f617c283_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "予以协助和配合", false⟩
theorem rule_95f0f617c283_7 (xs : List Entry) :
    review check_95f0f617c283_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95f0f617c283_7 x :=
  witness _ _
example : tests check_95f0f617c283_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文节选
第十三条（节选）　任何单位和个人不得将农药包装废弃物提供或者出售给无许可证的单位进行资源化利用。
普遍禁止
-/
def check_2746e1b58431_13 : Rule := ⟨.publicActors, "任何单位和个人", "将农药包装废弃物提供或者出售给无许可证的单位进行资源化利用", true⟩
theorem rule_2746e1b58431_13 (xs : List Entry) :
    review check_2746e1b58431_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2746e1b58431_13 x :=
  witness _ _
example : tests check_2746e1b58431_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第二十七条（节选）　任何单位和个人都不得擅自改变已建成绿地的使用性质。
普遍禁止
-/
def check_28538618fb8a_27 : Rule := ⟨.publicActors, "任何单位和个人都", "擅自改变已建成绿地的使用性质", true⟩
theorem rule_28538618fb8a_27 (xs : List Entry) :
    review check_28538618fb8a_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28538618fb8a_27 x :=
  witness _ _
example : tests check_28538618fb8a_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第四条（节选）　村民委员会、居民委员会应当协助做好大遗址保护工作。
村居委员会职责
-/
def check_6d5f6a366d15_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好大遗址保护工作", false⟩
theorem rule_6d5f6a366d15_4 (xs : List Entry) :
    review check_6d5f6a366d15_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d5f6a366d15_4 x :=
  witness _ _
example : tests check_6d5f6a366d15_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当按照职责做好居家养老服务设施建设管理、资源整合、政策宣传、网络建设、服务需求和质量评估等工作，监督、指导村民委员会、居民委员会、养老服务中心（站）、养老服务机构、社会组织和个人开展居家养老服务工作。
乡镇和街道职责
-/
def check_6bc60f43a4a2_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好居家养老服务设施建设管理、资源整合、政策宣传、网络建设、服务需求和质量评估等工作，监督、指导村民委员会、居民委员会、养老服务中心（站）、养老服务机构、社会组织和个人开展居家养老服务工作", false⟩
theorem rule_6bc60f43a4a2_8 (xs : List Entry) :
    review check_6bc60f43a4a2_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bc60f43a4a2_8 x :=
  witness _ _
example : tests check_6bc60f43a4a2_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第九条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好居家老年人基本信息登记、需求调查、意见收集，居家养老设施运营、维护、管理，居家养老服务监督工作，开展定期探访、文体娱乐、互助养老、志愿服务等活动。
村居委员会职责
-/
def check_6bc60f43a4a2_9 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好居家老年人基本信息登记、需求调查、意见收集，居家养老设施运营、维护、管理，居家养老服务监督工作，开展定期探访、文体娱乐、互助养老、志愿服务等活动", false⟩
theorem rule_6bc60f43a4a2_9 (xs : List Entry) :
    review check_6bc60f43a4a2_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bc60f43a4a2_9 x :=
  witness _ _
example : tests check_6bc60f43a4a2_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十九条（节选）　村民委员会、居民委员会应当将养老服务站与文化、体育、教育等公共服务设施的功能相衔接，组织开展适合老年人的群众性文化、体育、娱乐等活动，丰富老年人的精神文化生活。
村居委员会职责
-/
def check_6bc60f43a4a2_19 : Rule := ⟨.committees, "村民委员会、居民委员会", "将养老服务站与文化、体育、教育等公共服务设施的功能相衔接，组织开展适合老年人的群众性文化、体育、娱乐等活动，丰富老年人的精神文化生活", false⟩
theorem rule_6bc60f43a4a2_19 (xs : List Entry) :
    review check_6bc60f43a4a2_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bc60f43a4a2_19 x :=
  witness _ _
example : tests check_6bc60f43a4a2_19 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当通过新建、改建、整合等方式，建设老年食堂、老年助餐点，为有需求的老年人提供集中用餐和上门送餐服务。
乡镇和街道职责
-/
def check_6bc60f43a4a2_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "通过新建、改建、整合等方式，建设老年食堂、老年助餐点，为有需求的老年人提供集中用餐和上门送餐服务", false⟩
theorem rule_6bc60f43a4a2_20 (xs : List Entry) :
    review check_6bc60f43a4a2_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bc60f43a4a2_20 x :=
  witness _ _
example : tests check_6bc60f43a4a2_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照职责和精神文明建设指导委员会的办事机构要求，做好文明行为促进工作。
乡镇和街道职责
-/
def check_21fdee3ac3dc_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责和精神文明建设指导委员会的办事机构要求，做好文明行为促进工作", false⟩
theorem rule_21fdee3ac3dc_6 (xs : List Entry) :
    review check_21fdee3ac3dc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21fdee3ac3dc_6 x :=
  witness _ _
example : tests check_21fdee3ac3dc_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处应当完善基层公共服务，加强矛盾纠纷调解，将文明行为促进工作与文明村镇、文明社区创建相结合，促进所属村、社区文明共建、邻里互助。
乡镇和街道职责
-/
def check_21fdee3ac3dc_28 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "完善基层公共服务，加强矛盾纠纷调解，将文明行为促进工作与文明村镇、文明社区创建相结合，促进所属村、社区文明共建、邻里互助", false⟩
theorem rule_21fdee3ac3dc_28 (xs : List Entry) :
    review check_21fdee3ac3dc_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21fdee3ac3dc_28 x :=
  witness _ _
example : tests check_21fdee3ac3dc_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当组织落实本辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作。
乡镇和街道职责
-/
def check_e43c8de0c809_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织落实本辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作", false⟩
theorem rule_e43c8de0c809_3 (xs : List Entry) :
    review check_e43c8de0c809_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e43c8de0c809_3 x :=
  witness _ _
example : tests check_e43c8de0c809_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第十八条（节选）　任何单位和个人不得向龙子湖水体排放生产、生活污水。
普遍禁止
-/
def check_71a5902281b4_18 : Rule := ⟨.publicActors, "任何单位和个人", "向龙子湖水体排放生产、生活污水", true⟩
theorem rule_71a5902281b4_18 (xs : List Entry) :
    review check_71a5902281b4_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71a5902281b4_18 x :=
  witness _ _
example : tests check_71a5902281b4_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
