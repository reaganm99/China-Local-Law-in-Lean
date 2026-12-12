import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二十三条（节选）　专业性较强的地方性法规草案，可以委托社会组织、有关专家、教学科研单位起草。
可选委托、授权及邀请
-/
def check_bfd4409ecff7_23 : Rule := ⟨"专业性较强的地方性法规草案，", none, none, .entrust, "委托", "社会组织、有关专家、教学科研单位起草"⟩
theorem rule_bfd4409ecff7_23 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_23 e c = .supported ↔ supported check_bfd4409ecff7_23 e c :=
  supported_iff check_bfd4409ecff7_23 e c
example : tests check_bfd4409ecff7_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二十七条（节选）　有关专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_bfd4409ecff7_27 : Rule := ⟨"有关专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_bfd4409ecff7_27 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_27 e c = .supported ↔ supported check_bfd4409ecff7_27 e c :=
  supported_iff check_bfd4409ecff7_27 e c
example : tests check_bfd4409ecff7_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二十八条（节选）　专门委员会和常务委员会法制工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_bfd4409ecff7_28 : Rule := ⟨"专门委员会和常务委员会法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_bfd4409ecff7_28 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_28 e c = .supported ↔ supported check_bfd4409ecff7_28 e c :=
  supported_iff check_bfd4409ecff7_28 e c
example : tests check_bfd4409ecff7_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_bfd4409ecff7_36 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_bfd4409ecff7_36 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_36 e c = .supported ↔ supported check_bfd4409ecff7_36 e c :=
  supported_iff check_bfd4409ecff7_36 e c
example : tests check_bfd4409ecff7_36 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_bfd4409ecff7_37 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_bfd4409ecff7_37 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_37 e c = .supported ↔ supported check_bfd4409ecff7_37 e c :=
  supported_iff check_bfd4409ecff7_37 e c
example : tests check_bfd4409ecff7_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三十九条（节选）　常务委员会审议地方性法规案时，根据需要可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_bfd4409ecff7_39 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_bfd4409ecff7_39 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_39 e c = .supported ↔ supported check_bfd4409ecff7_39 e c :=
  supported_iff check_bfd4409ecff7_39 e c
example : tests check_bfd4409ecff7_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第五十一条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_bfd4409ecff7_51 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_bfd4409ecff7_51 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_51 e c = .supported ↔ supported check_bfd4409ecff7_51 e c :=
  supported_iff check_bfd4409ecff7_51 e c
example : tests check_bfd4409ecff7_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十四条（节选）　地方性法规案搁置审议满一年的，或者因暂不付表决经过一年没有再次列入会议议程审议的，市人民代表大会主席团或者常务委员会主任会议可以决定终止审议，
可选决策程序
-/
def check_bfd4409ecff7_74 : Rule := ⟨"地方性法规案搁置审议满一年的，或者因暂不付表决经过一年没有再次列入会议议程审议的，市人民代表大会主席团或者常务委员会主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_bfd4409ecff7_74 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_74 e c = .supported ↔ supported check_bfd4409ecff7_74 e c :=
  supported_iff check_bfd4409ecff7_74 e c
example : tests check_bfd4409ecff7_74 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十八条（节选）　常务委员会法制工作机构根据需要可以组织对有关地方性法规进行立法后评估，
可选组织及规划
-/
def check_bfd4409ecff7_78 : Rule := ⟨"常务委员会法制工作机构根据需要", none, none, .organization, "组织", "对有关地方性法规进行立法后评估"⟩
theorem rule_bfd4409ecff7_78 (e : Evidence) (c : Claim) :
    review check_bfd4409ecff7_78 e c = .supported ↔ supported check_bfd4409ecff7_78 e c :=
  supported_iff check_bfd4409ecff7_78 e c
example : tests check_bfd4409ecff7_78 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第十四条（节选）　学校可以设立专职或者兼职冰雪运动体育教练员岗位，
可选组织及规划
-/
def check_f34730251f66_14 : Rule := ⟨"学校", none, none, .organization, "设立", "专职或者兼职冰雪运动体育教练员岗位"⟩
theorem rule_f34730251f66_14 (e : Evidence) (c : Claim) :
    review check_f34730251f66_14 e c = .supported ↔ supported check_f34730251f66_14 e c :=
  supported_iff check_f34730251f66_14 e c
example : tests check_f34730251f66_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第十六条（节选）　市教育行政部门可以设立校园冰雪活动周或者探索设立冰雪假期，
可选组织及规划
-/
def check_f34730251f66_16 : Rule := ⟨"市教育行政部门", none, none, .organization, "设立", "校园冰雪活动周或者探索设立冰雪假期"⟩
theorem rule_f34730251f66_16 (e : Evidence) (c : Claim) :
    review check_f34730251f66_16 e c = .supported ↔ supported check_f34730251f66_16 e c :=
  supported_iff check_f34730251f66_16 e c
example : tests check_f34730251f66_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第十三条（节选）　因同一事由引起的集体投诉，投诉人可以推荐三至五名代表进行投诉。
可选申请及提议
-/
def check_0827004afcca_13 : Rule := ⟨"因同一事由引起的集体投诉，投诉人", none, none, .request, "推荐", "三至五名代表进行投诉"⟩
theorem rule_0827004afcca_13 (e : Evidence) (c : Claim) :
    review check_0827004afcca_13 e c = .supported ↔ supported check_0827004afcca_13 e c :=
  supported_iff check_0827004afcca_13 e c
example : tests check_0827004afcca_13 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第四十三条（节选）　其他粪便处理设施由产权单位或者管理单位负责清淘，可以委托市容环境卫生作业单位有偿清淘。
可选委托、授权及邀请
-/
def check_3dc8d3147aba_43 : Rule := ⟨"其他粪便处理设施由产权单位或者管理单位负责清淘，", none, none, .entrust, "委托", "市容环境卫生作业单位有偿清淘"⟩
theorem rule_3dc8d3147aba_43 (e : Evidence) (c : Claim) :
    review check_3dc8d3147aba_43 e c = .supported ↔ supported check_3dc8d3147aba_43 e c :=
  supported_iff check_3dc8d3147aba_43 e c
example : tests check_3dc8d3147aba_43 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第七十六条（节选）　市容环卫部门可以聘请环境卫生作业人员、物业服务企业和社区物业服务机构有关人员、社区工作人员等作为环境卫生监督员。
可选委托、授权及邀请
-/
def check_3dc8d3147aba_76 : Rule := ⟨"市容环卫部门", none, none, .entrust, "聘请", "环境卫生作业人员、物业服务企业和社区物业服务机构有关人员、社区工作人员等作为环境卫生监督员"⟩
theorem rule_3dc8d3147aba_76 (e : Evidence) (c : Claim) :
    review check_3dc8d3147aba_76 e c = .supported ↔ supported check_3dc8d3147aba_76 e c :=
  supported_iff check_3dc8d3147aba_76 e c
example : tests check_3dc8d3147aba_76 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第七十三条（节选）　市人民政府可以根据本条例规定，制定相关配套实施规定。
可选组织及规划
-/
def check_74a9f6ad62ef_73 : Rule := ⟨"市人民政府", none, some "根据本条例规定", .organization, "制定", "相关配套实施规定"⟩
theorem rule_74a9f6ad62ef_73 (e : Evidence) (c : Claim) :
    review check_74a9f6ad62ef_73 e c = .supported ↔ supported check_74a9f6ad62ef_73 e c :=
  supported_iff check_74a9f6ad62ef_73 e c
example : tests check_74a9f6ad62ef_73 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十二条（节选）　在保障城市轨道交通运营安全的前提下，在国土空间规划确定的城市轨道交通用地范围及其空间内，可以依法进行土地综合开发。
可选办理方式
-/
def check_8bb90a4ad258_12 : Rule := ⟨"在保障城市轨道交通运营安全的前提下，在国土空间规划确定的城市轨道交通用地范围及其空间内，", none, some "依法", .method, "进行", "土地综合开发"⟩
theorem rule_8bb90a4ad258_12 (e : Evidence) (c : Claim) :
    review check_8bb90a4ad258_12 e c = .supported ↔ supported check_8bb90a4ad258_12 e c :=
  supported_iff check_8bb90a4ad258_12 e c
example : tests check_8bb90a4ad258_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第二十七条（节选）　学校和家长可以利用劳动实践教育基地、研学实践教育营地（基地）等校外资源，
可选办理方式
-/
def check_a8eb9c3d8121_27 : Rule := ⟨"学校和家长", none, none, .method, "利用", "劳动实践教育基地、研学实践教育营地（基地）等校外资源"⟩
theorem rule_a8eb9c3d8121_27 (e : Evidence) (c : Claim) :
    review check_a8eb9c3d8121_27 e c = .supported ↔ supported check_a8eb9c3d8121_27 e c :=
  supported_iff check_a8eb9c3d8121_27 e c
example : tests check_a8eb9c3d8121_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第二十七条（节选）　以技术开发、技术转让、技术咨询、技术服务为内容的技术承包和技术产权交易合同，可以根据合同内容确定合同的类型，
可选决策程序
-/
def check_4bb0702fabce_27 : Rule := ⟨"以技术开发、技术转让、技术咨询、技术服务为内容的技术承包和技术产权交易合同，", none, some "根据合同内容", .decision, "确定", "合同的类型"⟩
theorem rule_4bb0702fabce_27 (e : Evidence) (c : Claim) :
    review check_4bb0702fabce_27 e c = .supported ↔ supported check_4bb0702fabce_27 e c :=
  supported_iff check_4bb0702fabce_27 e c
example : tests check_4bb0702fabce_27 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第九条（节选）　经业主依法决定，并经法定程序批准，改造后老旧住宅小区物业管理区域内可以建设物业服务用房。
可选组织及规划
-/
def check_335e4d9a679b_9 : Rule := ⟨"经业主依法决定，并经法定程序批准，改造后老旧住宅小区物业管理区域内", some "经业主依法决定", none, .organization, "建设", "物业服务用房"⟩
theorem rule_335e4d9a679b_9 (e : Evidence) (c : Claim) :
    review check_335e4d9a679b_9 e c = .supported ↔ supported check_335e4d9a679b_9 e c :=
  supported_iff check_335e4d9a679b_9 e c
example : tests check_335e4d9a679b_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十七条（节选）　与沿江旅游相关的行业协会可以建立本行业优质服务标准，
可选组织及规划
-/
def check_f97717d27600_37 : Rule := ⟨"与沿江旅游相关的行业协会", none, none, .organization, "建立", "本行业优质服务标准"⟩
theorem rule_f97717d27600_37 (e : Evidence) (c : Claim) :
    review check_f97717d27600_37 e c = .supported ↔ supported check_f97717d27600_37 e c :=
  supported_iff check_f97717d27600_37 e c
example : tests check_f97717d27600_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第七条（节选）　常务委员会组成人员五人以上联名、市人大专门委员会和常务委员会法制工作机构，可以书面提出由常务委员会举行听证会的动议，
可选申请及提议
-/
def check_38db80434386_7 : Rule := ⟨"常务委员会组成人员五人以上联名、市人大专门委员会和常务委员会法制工作机构，", none, some "书面", .request, "提出", "由常务委员会举行听证会的动议"⟩
theorem rule_38db80434386_7 (e : Evidence) (c : Claim) :
    review check_38db80434386_7 e c = .supported ↔ supported check_38db80434386_7 e c :=
  supported_iff check_38db80434386_7 e c
example : tests check_38db80434386_7 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第十三条（节选）　听证会组织机构根据需要，可以邀请有关人员作为听证人。
可选委托、授权及邀请
-/
def check_38db80434386_13 : Rule := ⟨"听证会组织机构根据需要，", none, none, .entrust, "邀请", "有关人员作为听证人"⟩
theorem rule_38db80434386_13 (e : Evidence) (c : Claim) :
    review check_38db80434386_13 e c = .supported ↔ supported check_38db80434386_13 e c :=
  supported_iff check_38db80434386_13 e c
example : tests check_38db80434386_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第十七条（节选）　当事人自行拆除确有困难的，可以申请防控查处机关代为拆除，
可选申请及提议
-/
def check_348b32b5451e_17 : Rule := ⟨"当事人自行拆除确有困难的，", none, none, .request, "申请", "防控查处机关代为拆除"⟩
theorem rule_348b32b5451e_17 (e : Evidence) (c : Claim) :
    review check_348b32b5451e_17 e c = .supported ↔ supported check_348b32b5451e_17 e c :=
  supported_iff check_348b32b5451e_17 e c
example : tests check_348b32b5451e_17 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
