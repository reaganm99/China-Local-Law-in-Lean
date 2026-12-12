import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第十二条（节选）　向常务委员会报告的重大事项，经主任会议决定，可以书面进行审议。
可选办理方式
-/
def check_632d27a5ca05_12 : Rule := ⟨"向常务委员会报告的重大事项，经主任会议决定，", some "经主任会议决定", some "书面", .method, "进行", "审议"⟩
theorem rule_632d27a5ca05_12 (e : Evidence) (c : Claim) :
    review check_632d27a5ca05_12 e c = .supported ↔ supported check_632d27a5ca05_12 e c :=
  supported_iff check_632d27a5ca05_12 e c
example : tests check_632d27a5ca05_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第二十三条（节选）　对事实清楚、权利义务关系明确、争议不大的简单纠纷，可以采用简易方式进行调解。
可选办理方式
-/
def check_619a5241e8c3_23 : Rule := ⟨"对事实清楚、权利义务关系明确、争议不大的简单纠纷，", none, none, .method, "采用", "简易方式进行调解"⟩
theorem rule_619a5241e8c3_23 (e : Evidence) (c : Claim) :
    review check_619a5241e8c3_23 e c = .supported ↔ supported check_619a5241e8c3_23 e c :=
  supported_iff check_619a5241e8c3_23 e c
example : tests check_619a5241e8c3_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第十七条（节选）　国家机关、企业事业单位、社会团体获得批准的公务活动，可以委托旅行社办理交通、住宿、餐饮、会务等事项。
可选委托、授权及邀请
-/
def check_fbcf66140d21_17 : Rule := ⟨"国家机关、企业事业单位、社会团体获得批准的公务活动，", none, none, .entrust, "委托", "旅行社办理交通、住宿、餐饮、会务等事项"⟩
theorem rule_fbcf66140d21_17 (e : Evidence) (c : Claim) :
    review check_fbcf66140d21_17 e c = .supported ↔ supported check_fbcf66140d21_17 e c :=
  supported_iff check_fbcf66140d21_17 e c
example : tests check_fbcf66140d21_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第十四条（节选）　农村公路日常养护可以通过以工代赈、购买服务、设置公益性岗位等方式吸纳农村公路沿线群众参与养护，
可选办理方式
-/
def check_a64842f22181_14 : Rule := ⟨"农村公路日常养护", none, none, .method, "通过", "以工代赈、购买服务、设置公益性岗位等方式吸纳农村公路沿线群众参与养护"⟩
theorem rule_a64842f22181_14 (e : Evidence) (c : Claim) :
    review check_a64842f22181_14 e c = .supported ↔ supported check_a64842f22181_14 e c :=
  supported_iff check_a64842f22181_14 e c
example : tests check_a64842f22181_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第二十四条（节选）　地下人行通道和地下公共交通设施出入口、连通通道，在满足交通疏散、安全防灾、环境保护并符合相关技术标准规范的前提下，可以依法进行经营性开发。
可选办理方式
-/
def check_6af9e89ced0c_24 : Rule := ⟨"地下人行通道和地下公共交通设施出入口、连通通道，在满足交通疏散、安全防灾、环境保护并符合相关技术标准规范的前提下，", none, some "依法", .method, "进行", "经营性开发"⟩
theorem rule_6af9e89ced0c_24 (e : Evidence) (c : Claim) :
    review check_6af9e89ced0c_24 e c = .supported ↔ supported check_6af9e89ced0c_24 e c :=
  supported_iff check_6af9e89ced0c_24 e c
example : tests check_6af9e89ced0c_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第二十二条（节选）　法规案有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_01f462d4213f_22 : Rule := ⟨"法规案有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_01f462d4213f_22 (e : Evidence) (c : Claim) :
    review check_01f462d4213f_22 e c = .supported ↔ supported check_01f462d4213f_22 e c :=
  supported_iff check_01f462d4213f_22 e c
example : tests check_01f462d4213f_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第二十八条（节选）　常务委员会会议审议法规案时，对文本内容有重大分歧意见的，经主任会议决定，可以进行专项审议或者专题辩论，
可选办理方式
-/
def check_01f462d4213f_28 : Rule := ⟨"常务委员会会议审议法规案时，对文本内容有重大分歧意见的，经主任会议决定，", some "经主任会议决定", none, .method, "进行", "专项审议或者专题辩论"⟩
theorem rule_01f462d4213f_28 (e : Evidence) (c : Claim) :
    review check_01f462d4213f_28 e c = .supported ↔ supported check_01f462d4213f_28 e c :=
  supported_iff check_01f462d4213f_28 e c
example : tests check_01f462d4213f_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五十六条（节选）　法制委员会、有关专门委员会、法制工作机构对市人民政府制定的规章进行审查时，可以要求制定机关说明情况，
可选申请及提议
-/
def check_01f462d4213f_56 : Rule := ⟨"法制委员会、有关专门委员会、法制工作机构对市人民政府制定的规章进行审查时，", none, none, .request, "要求", "制定机关说明情况"⟩
theorem rule_01f462d4213f_56 (e : Evidence) (c : Claim) :
    review check_01f462d4213f_56 e c = .supported ↔ supported check_01f462d4213f_56 e c :=
  supported_iff check_01f462d4213f_56 e c
example : tests check_01f462d4213f_56 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第十条（节选）　城市节水主管部门可以根据供水情况和生活、生产需要调整用水计划，
可选决策程序
-/
def check_09ed195d39de_10 : Rule := ⟨"城市节水主管部门", none, some "根据供水情况和生活、生产需要", .decision, "调整", "用水计划"⟩
theorem rule_09ed195d39de_10 (e : Evidence) (c : Claim) :
    review check_09ed195d39de_10 e c = .supported ↔ supported check_09ed195d39de_10 e c :=
  supported_iff check_09ed195d39de_10 e c
example : tests check_09ed195d39de_10 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第七条（节选）　以少数民族学生为主的学校、班级以及其他教育机构，可以使用普通话、规范汉字和少数民族语言文字进行双语教学。
可选办理方式
-/
def check_85adbc4b9672_7 : Rule := ⟨"以少数民族学生为主的学校、班级以及其他教育机构，", none, none, .method, "使用", "普通话、规范汉字和少数民族语言文字进行双语教学"⟩
theorem rule_85adbc4b9672_7 (e : Evidence) (c : Claim) :
    review check_85adbc4b9672_7 e c = .supported ↔ supported check_85adbc4b9672_7 e c :=
  supported_iff check_85adbc4b9672_7 e c
example : tests check_85adbc4b9672_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第二十九条（节选）　基层自治组织、环保公益组织等实施环境公益项目，政府可以采取购买社会服务的形式给予经费支持。
可选办理方式
-/
def check_870b444ca203_29 : Rule := ⟨"基层自治组织、环保公益组织等实施环境公益项目，政府", none, none, .method, "采取", "购买社会服务的形式给予经费支持"⟩
theorem rule_870b444ca203_29 (e : Evidence) (c : Claim) :
    review check_870b444ca203_29 e c = .supported ↔ supported check_870b444ca203_29 e c :=
  supported_iff check_870b444ca203_29 e c
example : tests check_870b444ca203_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第十八条（节选）　监测、评估、自评可以委托第三方专业机构组织开展。
可选委托、授权及邀请
-/
def check_25bb6aea62f4_18 : Rule := ⟨"监测、评估、自评", none, none, .entrust, "委托", "第三方专业机构组织开展"⟩
theorem rule_25bb6aea62f4_18 (e : Evidence) (c : Claim) :
    review check_25bb6aea62f4_18 e c = .supported ↔ supported check_25bb6aea62f4_18 e c :=
  supported_iff check_25bb6aea62f4_18 e c
example : tests check_25bb6aea62f4_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第三十三条（节选）　处理情况紧急的燃气事故时，对影响抢修、抢救的障碍物，可以采取先行拆除、迁移等应急措施，
可选办理方式
-/
def check_2daf069caf0e_33 : Rule := ⟨"处理情况紧急的燃气事故时，对影响抢修、抢救的障碍物，", none, none, .method, "采取", "先行拆除、迁移等应急措施"⟩
theorem rule_2daf069caf0e_33 (e : Evidence) (c : Claim) :
    review check_2daf069caf0e_33 e c = .supported ↔ supported check_2daf069caf0e_33 e c :=
  supported_iff check_2daf069caf0e_33 e c
example : tests check_2daf069caf0e_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第十一条（节选）　环城林带内的自然环境和森林资源，在符合开发利用规划、不改变环城林带林地性质和不破坏林木资源的前提下，可以进行生态旅游开发利用。
可选办理方式
-/
def check_3fda07564dcd_11 : Rule := ⟨"环城林带内的自然环境和森林资源，在符合开发利用规划、不改变环城林带林地性质和不破坏林木资源的前提下，", none, none, .method, "进行", "生态旅游开发利用"⟩
theorem rule_3fda07564dcd_11 (e : Evidence) (c : Claim) :
    review check_3fda07564dcd_11 e c = .supported ↔ supported check_3fda07564dcd_11 e c :=
  supported_iff check_3fda07564dcd_11 e c
example : tests check_3fda07564dcd_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第十六条（节选）　在综保区内可以依法开展新型贸易业务，
可选组织及规划
-/
def check_61a23c41406f_16 : Rule := ⟨"在综保区内", none, some "依法", .organization, "开展", "新型贸易业务"⟩
theorem rule_61a23c41406f_16 (e : Evidence) (c : Claim) :
    review check_61a23c41406f_16 e c = .supported ↔ supported check_61a23c41406f_16 e c :=
  supported_iff check_61a23c41406f_16 e c
example : tests check_61a23c41406f_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第十七条（节选）　鼓励符合执业资格条件的组织和个人依法在高新区设立各类中介服务机构，经认定为高新技术产业服务的中介服务机构，可以享受高新区的有关优惠政策。
可选办理方式
-/
def check_fbb5fd33cf3d_17 : Rule := ⟨"鼓励符合执业资格条件的组织和个人依法在高新区设立各类中介服务机构，经认定为高新技术产业服务的中介服务机构，", none, none, .method, "享受", "高新区的有关优惠政策"⟩
theorem rule_fbb5fd33cf3d_17 (e : Evidence) (c : Claim) :
    review check_fbb5fd33cf3d_17 e c = .supported ↔ supported check_fbb5fd33cf3d_17 e c :=
  supported_iff check_fbb5fd33cf3d_17 e c
example : tests check_fbb5fd33cf3d_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
