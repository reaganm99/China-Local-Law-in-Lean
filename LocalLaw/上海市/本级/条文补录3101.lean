import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六十九条（节选）　评价工作可以委托第三方专业机构开展。
可选委托、授权及邀请
-/
def check_94f4eb59eabd_69 : Rule := ⟨"评价工作", none, none, .entrust, "委托", "第三方专业机构开展"⟩
theorem rule_94f4eb59eabd_69 (e : Evidence) (c : Claim) :
    review check_94f4eb59eabd_69 e c = .supported ↔ supported check_94f4eb59eabd_69 e c :=
  supported_iff check_94f4eb59eabd_69 e c
example : tests check_94f4eb59eabd_69 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第二十五条（节选）　因突发事件等特殊情况，所需检验项目超出检验机构资质范围的，市质量技术监督部门可以临时指定具有相应检测能力的检验机构承担检验工作。
可选委托、授权及邀请
-/
def check_2515c7d45b79_25 : Rule := ⟨"因突发事件等特殊情况，所需检验项目超出检验机构资质范围的，市质量技术监督部门", none, some "临时", .entrust, "指定", "具有相应检测能力的检验机构承担检验工作"⟩
theorem rule_2515c7d45b79_25 (e : Evidence) (c : Claim) :
    review check_2515c7d45b79_25 e c = .supported ↔ supported check_2515c7d45b79_25 e c :=
  supported_iff check_2515c7d45b79_25 e c
example : tests check_2515c7d45b79_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第二十三条（节选）　一对夫妻共同生育了三个子女，其中一个子女经区或者市病残儿医学鉴定机构鉴定为非遗传性残疾的，可以要求安排再生育子女。
可选申请及提议
-/
def check_638d23623fa4_23 : Rule := ⟨"一对夫妻共同生育了三个子女，其中一个子女经区或者市病残儿医学鉴定机构鉴定为非遗传性残疾的，", none, none, .request, "要求", "安排再生育子女"⟩
theorem rule_638d23623fa4_23 (e : Evidence) (c : Claim) :
    review check_638d23623fa4_23 e c = .supported ↔ supported check_638d23623fa4_23 e c :=
  supported_iff check_638d23623fa4_23 e c
example : tests check_638d23623fa4_23 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第二十四条（节选）　从外省、自治区、直辖市迁入本市的少数民族公民，迁入前取得原户籍地县级以上卫生健康部门再生育子女证明的，可以要求安排再生育子女。
可选申请及提议
-/
def check_638d23623fa4_24 : Rule := ⟨"从外省、自治区、直辖市迁入本市的少数民族公民，迁入前取得原户籍地县级以上卫生健康部门再生育子女证明的，", none, none, .request, "要求", "安排再生育子女"⟩
theorem rule_638d23623fa4_24 (e : Evidence) (c : Claim) :
    review check_638d23623fa4_24 e c = .supported ↔ supported check_638d23623fa4_24 e c :=
  supported_iff check_638d23623fa4_24 e c
example : tests check_638d23623fa4_24 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第十条（节选）　专门委员会下设综合性办事机构，可以根据工作需要设立相关专业性办事机构，
可选组织及规划
-/
def check_67e45eb19923_10 : Rule := ⟨"专门委员会下设综合性办事机构，", none, some "根据工作需要", .organization, "设立", "相关专业性办事机构"⟩
theorem rule_67e45eb19923_10 (e : Evidence) (c : Claim) :
    review check_67e45eb19923_10 e c = .supported ↔ supported check_67e45eb19923_10 e c :=
  supported_iff check_67e45eb19923_10 e c
example : tests check_67e45eb19923_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第十八条（节选）　对于暂时不能列入会议议程的议案，专门委员会可以建议列入市人民代表大会常务委员会的立法规划或者相关工作计划，
可选申请及提议
-/
def check_8b14ba6289a5_18 : Rule := ⟨"对于暂时不能列入会议议程的议案，专门委员会", none, none, .request, "建议", "列入市人民代表大会常务委员会的立法规划或者相关工作计划"⟩
theorem rule_8b14ba6289a5_18 (e : Evidence) (c : Claim) :
    review check_8b14ba6289a5_18 e c = .supported ↔ supported check_8b14ba6289a5_18 e c :=
  supported_iff check_8b14ba6289a5_18 e c
example : tests check_8b14ba6289a5_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第二十二条（节选）　代表对本市有关机关办理代表议案审议结果报告的情况，可以进行视察，
可选办理方式
-/
def check_8b14ba6289a5_22 : Rule := ⟨"代表对本市有关机关办理代表议案审议结果报告的情况，", none, none, .method, "进行", "视察"⟩
theorem rule_8b14ba6289a5_22 (e : Evidence) (c : Claim) :
    review check_8b14ba6289a5_22 e c = .supported ↔ supported check_8b14ba6289a5_22 e c :=
  supported_iff check_8b14ba6289a5_22 e c
example : tests check_8b14ba6289a5_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第八条（节选）　常务委员会主任可以委托一位副主任召集并主持主任会议。
可选委托、授权及邀请
-/
def check_b6d160302ee2_8 : Rule := ⟨"常务委员会主任", none, none, .entrust, "委托", "一位副主任召集并主持主任会议"⟩
theorem rule_b6d160302ee2_8 (e : Evidence) (c : Claim) :
    review check_b6d160302ee2_8 e c = .supported ↔ supported check_b6d160302ee2_8 e c :=
  supported_iff check_b6d160302ee2_8 e c
example : tests check_b6d160302ee2_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第十三条（节选）　经常务委员会主任或主任委托的副主任确定，市人民政府、市监察委员会、市高级人民法院、市人民检察院以及有关部门的负责人可以列席主任会议。
可选议事与提交程序
-/
def check_b6d160302ee2_13 : Rule := ⟨"经常务委员会主任或主任委托的副主任确定，市人民政府、市监察委员会、市高级人民法院、市人民检察院以及有关部门的负责人", none, none, .convene, "列席", "主任会议"⟩
theorem rule_b6d160302ee2_13 (e : Evidence) (c : Claim) :
    review check_b6d160302ee2_13 e c = .supported ↔ supported check_b6d160302ee2_13 e c :=
  supported_iff check_b6d160302ee2_13 e c
example : tests check_b6d160302ee2_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第十四条（节选）　经常务委员会主任同意，部分议题可以进行书面审议。
可选办理方式
-/
def check_b6d160302ee2_14 : Rule := ⟨"经常务委员会主任同意，部分议题", some "经常务委员会主任同意", none, .method, "进行", "书面审议"⟩
theorem rule_b6d160302ee2_14 (e : Evidence) (c : Claim) :
    review check_b6d160302ee2_14 e c = .supported ↔ supported check_b6d160302ee2_14 e c :=
  supported_iff check_b6d160302ee2_14 e c
example : tests check_b6d160302ee2_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第十九条（节选）　会议纪要由常务委员会主任签发，主任可以委托副主任或秘书长签发。
可选委托、授权及邀请
-/
def check_b6d160302ee2_19 : Rule := ⟨"会议纪要由常务委员会主任签发，主任", none, none, .entrust, "委托", "副主任或秘书长签发"⟩
theorem rule_b6d160302ee2_19 (e : Evidence) (c : Claim) :
    review check_b6d160302ee2_19 e c = .supported ↔ supported check_b6d160302ee2_19 e c :=
  supported_iff check_b6d160302ee2_19 e c
example : tests check_b6d160302ee2_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第二十条（节选）　主任会议讨论的重要问题和决定的事项，经常务委员会主任或主任委托的副主任同意，可以发布新闻。
可选办理方式
-/
def check_b6d160302ee2_20 : Rule := ⟨"主任会议讨论的重要问题和决定的事项，经常务委员会主任或主任委托的副主任同意，", none, none, .method, "发布", "新闻"⟩
theorem rule_b6d160302ee2_20 (e : Evidence) (c : Claim) :
    review check_b6d160302ee2_20 e c = .supported ↔ supported check_b6d160302ee2_20 e c :=
  supported_iff check_b6d160302ee2_20 e c
example : tests check_b6d160302ee2_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十条（节选）　在开展主动审查、依申请审查、移送审查过程中，发现其他相关规范性文件存在共性问题的，可以一并进行专项审查。
可选办理方式
-/
def check_5b5b877011dc_20 : Rule := ⟨"在开展主动审查、依申请审查、移送审查过程中，发现其他相关规范性文件存在共性问题的，", none, some "一并", .method, "进行", "专项审查"⟩
theorem rule_5b5b877011dc_20 (e : Evidence) (c : Claim) :
    review check_5b5b877011dc_20 e c = .supported ↔ supported check_5b5b877011dc_20 e c :=
  supported_iff check_5b5b877011dc_20 e c
example : tests check_5b5b877011dc_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十四条（节选）　在主动审查、移送审查、专项审查中，或者根据审查要求、审查建议进行审查研究中，可以要求制定机关书面说明有关情况或者补充相关材料。
可选申请及提议
-/
def check_5b5b877011dc_24 : Rule := ⟨"在主动审查、移送审查、专项审查中，或者根据审查要求、审查建议进行审查研究中，", none, none, .request, "要求", "制定机关书面说明有关情况或者补充相关材料"⟩
theorem rule_5b5b877011dc_24 (e : Evidence) (c : Claim) :
    review check_5b5b877011dc_24 e c = .supported ↔ supported check_5b5b877011dc_24 e c :=
  supported_iff check_5b5b877011dc_24 e c
example : tests check_5b5b877011dc_24 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十六条（节选）　对规范性文件进行审查研究，根据需要可以进行实地调研，
可选办理方式
-/
def check_5b5b877011dc_26 : Rule := ⟨"对规范性文件进行审查研究，根据需要", some "根据需要", none, .method, "进行", "实地调研"⟩
theorem rule_5b5b877011dc_26 (e : Evidence) (c : Claim) :
    review check_5b5b877011dc_26 e c = .supported ↔ supported check_5b5b877011dc_26 e c :=
  supported_iff check_5b5b877011dc_26 e c
example : tests check_5b5b877011dc_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第十条（节选）　对提请市人大常委会审议并作决议、决定或者向市人大常委会报告的重大事项，市人大常委会主任会议可以决定交由市人民代表大会有关的专门委员会或者市人大常委会工作委员会进行审议或者调查研究。
可选决策程序
-/
def check_d5224918ca12_10 : Rule := ⟨"对提请市人大常委会审议并作决议、决定或者向市人大常委会报告的重大事项，市人大常委会主任会议", none, none, .decision, "决定", "交由市人民代表大会有关的专门委员会或者市人大常委会工作委员会进行审议或者调查研究"⟩
theorem rule_d5224918ca12_10 (e : Evidence) (c : Claim) :
    review check_d5224918ca12_10 e c = .supported ↔ supported check_d5224918ca12_10 e c :=
  supported_iff check_d5224918ca12_10 e c
example : tests check_d5224918ca12_10 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第十四条（节选）　常务委员会举行会议的时候，经主任会议同意，可以邀请基层立法联系点的代表等社会有关方面人士旁听会议。
可选委托、授权及邀请
-/
def check_38835c5162f5_14 : Rule := ⟨"常务委员会举行会议的时候，经主任会议同意，", some "经主任会议同意", none, .entrust, "邀请", "基层立法联系点的代表等社会有关方面人士旁听会议"⟩
theorem rule_38835c5162f5_14 (e : Evidence) (c : Claim) :
    review check_38835c5162f5_14 e c = .supported ↔ supported check_38835c5162f5_14 e c :=
  supported_iff check_38835c5162f5_14 e c
example : tests check_38835c5162f5_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第十五条（节选）　根据需要，可以召开分组会议，
可选议事与提交程序
-/
def check_38835c5162f5_15 : Rule := ⟨"根据需要，", some "根据需要", none, .convene, "召开", "分组会议"⟩
theorem rule_38835c5162f5_15 (e : Evidence) (c : Claim) :
    review check_38835c5162f5_15 e c = .supported ↔ supported check_38835c5162f5_15 e c :=
  supported_iff check_38835c5162f5_15 e c
example : tests check_38835c5162f5_15 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第二十三条（节选）　常务委员会会议审议议案时，提议案的机关、专门委员会或者常务委员会组成人员五人以上联名，可以提出对议案的修正案。
可选申请及提议
-/
def check_38835c5162f5_23 : Rule := ⟨"常务委员会会议审议议案时，提议案的机关、专门委员会或者常务委员会组成人员五人以上联名，", none, none, .request, "提出", "对议案的修正案"⟩
theorem rule_38835c5162f5_23 (e : Evidence) (c : Claim) :
    review check_38835c5162f5_23 e c = .supported ↔ supported check_38835c5162f5_23 e c :=
  supported_iff check_38835c5162f5_23 e c
example : tests check_38835c5162f5_23 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第十九条（节选）　主席团认为必要的时候，或者经代表团提议、主席团同意，可以召开大会全体会议进行大会发言，
可选议事与提交程序
-/
def check_7de648ef3620_19 : Rule := ⟨"主席团认为必要的时候，或者经代表团提议、主席团同意，", none, none, .convene, "召开", "大会全体会议进行大会发言"⟩
theorem rule_7de648ef3620_19 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_19 e c = .supported ↔ supported check_7de648ef3620_19 e c :=
  supported_iff check_7de648ef3620_19 e c
example : tests check_7de648ef3620_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二十条（节选）　秘书处可以设立若干工作机构。
可选组织及规划
-/
def check_7de648ef3620_20 : Rule := ⟨"秘书处", none, none, .organization, "设立", "若干工作机构"⟩
theorem rule_7de648ef3620_20 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_20 e c = .supported ↔ supported check_7de648ef3620_20 e c :=
  supported_iff check_7de648ef3620_20 e c
example : tests check_7de648ef3620_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二十二条（节选）　本市选出的全国人民代表大会代表，可以列席市人民代表大会会议；
可选议事与提交程序
-/
def check_7de648ef3620_22 : Rule := ⟨"本市选出的全国人民代表大会代表，", none, none, .convene, "列席", "市人民代表大会会议"⟩
theorem rule_7de648ef3620_22 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_22 e c = .supported ↔ supported check_7de648ef3620_22 e c :=
  supported_iff check_7de648ef3620_22 e c
example : tests check_7de648ef3620_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二十四条（节选）　市人民代表大会会议根据需要可以举行新闻发布会和记者招待会。
可选议事与提交程序
-/
def check_7de648ef3620_24 : Rule := ⟨"市人民代表大会会议根据需要", none, none, .convene, "举行", "新闻发布会和记者招待会"⟩
theorem rule_7de648ef3620_24 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_24 e c = .supported ↔ supported check_7de648ef3620_24 e c :=
  supported_iff check_7de648ef3620_24 e c
example : tests check_7de648ef3620_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第三十四条（节选）　市人民代表大会各专门委员会审议议案，涉及专门性问题的，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_7de648ef3620_34 : Rule := ⟨"市人民代表大会各专门委员会审议议案，涉及专门性问题的，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_7de648ef3620_34 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_34 e c = .supported ↔ supported check_7de648ef3620_34 e c :=
  supported_iff check_7de648ef3620_34 e c
example : tests check_7de648ef3620_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第四十一条（节选）　市人民代表大会会议举行前，常务委员会可以公布准备提请会议审议的重要的地方性法规草案，
可选办理方式
-/
def check_7de648ef3620_41 : Rule := ⟨"市人民代表大会会议举行前，常务委员会", none, none, .method, "公布", "准备提请会议审议的重要的地方性法规草案"⟩
theorem rule_7de648ef3620_41 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_41 e c = .supported ↔ supported check_7de648ef3620_41 e c :=
  supported_iff check_7de648ef3620_41 e c
example : tests check_7de648ef3620_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第四十三条（节选）　财政经济委员会和有关的专门委员会对国民经济和社会发展计划、预算进行初步审查的时候，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_7de648ef3620_43 : Rule := ⟨"财政经济委员会和有关的专门委员会对国民经济和社会发展计划、预算进行初步审查的时候，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_7de648ef3620_43 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_43 e c = .supported ↔ supported check_7de648ef3620_43 e c :=
  supported_iff check_7de648ef3620_43 e c
example : tests check_7de648ef3620_43 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六十一条（节选）　市人民代表大会会议期间，代表十人以上联名，可以书面提出对市人民政府及其部门，
可选申请及提议
-/
def check_7de648ef3620_61 : Rule := ⟨"市人民代表大会会议期间，代表十人以上联名，", none, some "书面", .request, "提出", "对市人民政府及其部门"⟩
theorem rule_7de648ef3620_61 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_61 e c = .supported ↔ supported check_7de648ef3620_61 e c :=
  supported_iff check_7de648ef3620_61 e c
example : tests check_7de648ef3620_61 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六十四条（节选）　提出质询案的代表半数以上对受质询机关的答复不满意的，可以提出重新答复的要求，
可选申请及提议
-/
def check_7de648ef3620_64 : Rule := ⟨"提出质询案的代表半数以上对受质询机关的答复不满意的，", none, none, .request, "提出", "重新答复的要求"⟩
theorem rule_7de648ef3620_64 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_64 e c = .supported ↔ supported check_7de648ef3620_64 e c :=
  supported_iff check_7de648ef3620_64 e c
example : tests check_7de648ef3620_64 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十四条（节选）　市物价局可以根据国家有关制止牟取暴利的规定，公布本市实施反暴利规定的商品和服务项目。
可选办理方式
-/
def check_af5ba4684db7_24 : Rule := ⟨"市物价局", none, some "根据国家有关制止牟取暴利的规定", .method, "公布", "本市实施反暴利规定的商品和服务项目"⟩
theorem rule_af5ba4684db7_24 (e : Evidence) (c : Claim) :
    review check_af5ba4684db7_24 e c = .supported ↔ supported check_af5ba4684db7_24 e c :=
  supported_iff check_af5ba4684db7_24 e c
example : tests check_af5ba4684db7_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八十条（节选）　灵活就业人员失业后，符合规定条件的，可以申请领取失业保险金。
可选申请及提议
-/
def check_9f983cac7d49_80 : Rule := ⟨"灵活就业人员失业后，符合规定条件的，", none, none, .request, "申请", "领取失业保险金"⟩
theorem rule_9f983cac7d49_80 (e : Evidence) (c : Claim) :
    review check_9f983cac7d49_80 e c = .supported ↔ supported check_9f983cac7d49_80 e c :=
  supported_iff check_9f983cac7d49_80 e c
example : tests check_9f983cac7d49_80 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第二十四条（节选）　业主大会可以根据业主委员会工作情况决定给予业主委员会委员适当的津贴。
可选决策程序
-/
def check_8951bc663b8b_24 : Rule := ⟨"业主大会", none, some "根据业主委员会工作情况", .decision, "决定", "给予业主委员会委员适当的津贴"⟩
theorem rule_8951bc663b8b_24 (e : Evidence) (c : Claim) :
    review check_8951bc663b8b_24 e c = .supported ↔ supported check_8951bc663b8b_24 e c :=
  supported_iff check_8951bc663b8b_24 e c
example : tests check_8951bc663b8b_24 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第五十一条（节选）　业主大会可以授权业主委员会同意利用全体业主共用部分从事相关活动。
可选委托、授权及邀请
-/
def check_8951bc663b8b_51 : Rule := ⟨"业主大会", none, none, .entrust, "授权", "业主委员会同意利用全体业主共用部分从事相关活动"⟩
theorem rule_8951bc663b8b_51 (e : Evidence) (c : Claim) :
    review check_8951bc663b8b_51 e c = .supported ↔ supported check_8951bc663b8b_51 e c :=
  supported_iff check_8951bc663b8b_51 e c
example : tests check_8951bc663b8b_51 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第二十六条（节选）　人民法院在登记立案后或者审理过程中，认为适宜调解的案件，经当事人同意，可以依法进行司法调解。
可选办理方式
-/
def check_6fc2556db1f8_26 : Rule := ⟨"人民法院在登记立案后或者审理过程中，认为适宜调解的案件，经当事人同意，", some "经当事人同意", some "依法", .method, "进行", "司法调解"⟩
theorem rule_6fc2556db1f8_26 (e : Evidence) (c : Claim) :
    review check_6fc2556db1f8_26 e c = .supported ↔ supported check_6fc2556db1f8_26 e c :=
  supported_iff check_6fc2556db1f8_26 e c
example : tests check_6fc2556db1f8_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十二条（节选）　登记为社会服务机构、公司等的调解组织调解矛盾纠纷，可以收取合理费用，
可选办理方式
-/
def check_6fc2556db1f8_32 : Rule := ⟨"登记为社会服务机构、公司等的调解组织调解矛盾纠纷，", none, none, .method, "收取", "合理费用"⟩
theorem rule_6fc2556db1f8_32 (e : Evidence) (c : Claim) :
    review check_6fc2556db1f8_32 e c = .supported ↔ supported check_6fc2556db1f8_32 e c :=
  supported_iff check_6fc2556db1f8_32 e c
example : tests check_6fc2556db1f8_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二十条（节选）　逾期不整改的，市科技、财政等行政管理部门对其后续申请使用本市财政资金出资购置、建设大型科学仪器设施进行评议时，可以提出限制性意见。
可选申请及提议
-/
def check_3530722c2e52_20 : Rule := ⟨"逾期不整改的，市科技、财政等行政管理部门对其后续申请使用本市财政资金出资购置、建设大型科学仪器设施进行评议时，", none, none, .request, "提出", "限制性意见"⟩
theorem rule_3530722c2e52_20 (e : Evidence) (c : Claim) :
    review check_3530722c2e52_20 e c = .supported ↔ supported check_3530722c2e52_20 e c :=
  supported_iff check_3530722c2e52_20 e c
example : tests check_3530722c2e52_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第五条（节选）　家庭农场依法可以享受国家和本市的直接补贴和项目支持。
可选办理方式
-/
def check_b4a32d80851a_5 : Rule := ⟨"家庭农场依法", none, none, .method, "享受", "国家和本市的直接补贴和项目支持"⟩
theorem rule_b4a32d80851a_5 (e : Evidence) (c : Claim) :
    review check_b4a32d80851a_5 e c = .supported ↔ supported check_b4a32d80851a_5 e c :=
  supported_iff check_b4a32d80851a_5 e c
example : tests check_b4a32d80851a_5 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十四条（节选）　商务区管委会可以推荐在商务区内工作的外籍高层次人才、紧缺人才以及符合条件的外国投资者申请永久居留，
可选申请及提议
-/
def check_303415c401bf_64 : Rule := ⟨"商务区管委会", none, none, .request, "推荐", "在商务区内工作的外籍高层次人才、紧缺人才以及符合条件的外国投资者申请永久居留"⟩
theorem rule_303415c401bf_64 (e : Evidence) (c : Claim) :
    review check_303415c401bf_64 e c = .supported ↔ supported check_303415c401bf_64 e c :=
  supported_iff check_303415c401bf_64 e c
example : tests check_303415c401bf_64 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十七条（节选）　商务区内用人单位引进的符合条件的海内外优秀人才，可以按照规定享受办理本市常住户口等人才政策。
可选办理方式
-/
def check_303415c401bf_67 : Rule := ⟨"商务区内用人单位引进的符合条件的海内外优秀人才，", none, some "按照规定", .method, "享受", "办理本市常住户口等人才政策"⟩
theorem rule_303415c401bf_67 (e : Evidence) (c : Claim) :
    review check_303415c401bf_67 e c = .supported ↔ supported check_303415c401bf_67 e c :=
  supported_iff check_303415c401bf_67 e c
example : tests check_303415c401bf_67 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第五十四条（节选）　市人民代表大会常务委员会、市人民政府可以根据示范区建设的需要，决定就特定事项在示范区内暂时调整或者暂时停止适用有关地方性法规、政府规章部分规定。
可选决策程序
-/
def check_5179785fa92b_54 : Rule := ⟨"市人民代表大会常务委员会、市人民政府", none, some "根据示范区建设的需要", .decision, "决定", "就特定事项在示范区内暂时调整或者暂时停止适用有关地方性法规、政府规章部分规定"⟩
theorem rule_5179785fa92b_54 (e : Evidence) (c : Claim) :
    review check_5179785fa92b_54 e c = .supported ↔ supported check_5179785fa92b_54 e c :=
  supported_iff check_5179785fa92b_54 e c
example : tests check_5179785fa92b_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第四十七条（节选）　符合国家规定的公共图书馆、文化馆、国有博物馆（纪念馆）、国有美术馆、科技馆等公共文化设施的管理单位可以开展文化创意产品开发，
可选组织及规划
-/
def check_59b5edb871ff_47 : Rule := ⟨"符合国家规定的公共图书馆、文化馆、国有博物馆（纪念馆）、国有美术馆、科技馆等公共文化设施的管理单位", none, none, .organization, "开展", "文化创意产品开发"⟩
theorem rule_59b5edb871ff_47 (e : Evidence) (c : Claim) :
    review check_59b5edb871ff_47 e c = .supported ↔ supported check_59b5edb871ff_47 e c :=
  supported_iff check_59b5edb871ff_47 e c
example : tests check_59b5edb871ff_47 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第五十九条（节选）　享受养老服务补贴的老年人，可以选择相应的养老服务机构为其提供长期照护服务。
可选办理方式
-/
def check_47edc0560861_59 : Rule := ⟨"享受养老服务补贴的老年人，", none, none, .method, "选择", "相应的养老服务机构为其提供长期照护服务"⟩
theorem rule_47edc0560861_59 (e : Evidence) (c : Claim) :
    review check_47edc0560861_59 e c = .supported ↔ supported check_47edc0560861_59 e c :=
  supported_iff check_47edc0560861_59 e c
example : tests check_47edc0560861_59 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第三十一条（节选）　农村经营管理机构在监督检查中，可以进行现场检查，
可选办理方式
-/
def check_9bb66f7a66d1_31 : Rule := ⟨"农村经营管理机构在监督检查中，", none, none, .method, "进行", "现场检查"⟩
theorem rule_9bb66f7a66d1_31 (e : Evidence) (c : Claim) :
    review check_9bb66f7a66d1_31 e c = .supported ↔ supported check_9bb66f7a66d1_31 e c :=
  supported_iff check_9bb66f7a66d1_31 e c
example : tests check_9bb66f7a66d1_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第十二条（节选）　专门委员会审议的时候，可以邀请提出地方性法规案的代表列席会议。
可选委托、授权及邀请
-/
def check_46784262d050_12 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提出地方性法规案的代表列席会议"⟩
theorem rule_46784262d050_12 (e : Evidence) (c : Claim) :
    review check_46784262d050_12 e c = .supported ↔ supported check_46784262d050_12 e c :=
  supported_iff check_46784262d050_12 e c
example : tests check_46784262d050_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第十三条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_46784262d050_13 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_46784262d050_13 (e : Evidence) (c : Claim) :
    review check_46784262d050_13 e c = .supported ↔ supported check_46784262d050_13 e c :=
  supported_iff check_46784262d050_13 e c
example : tests check_46784262d050_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_46784262d050_18 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_46784262d050_18 (e : Evidence) (c : Claim) :
    review check_46784262d050_18 e c = .supported ↔ supported check_46784262d050_18 e c :=
  supported_iff check_46784262d050_18 e c
example : tests check_46784262d050_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第二十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_46784262d050_20 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_46784262d050_20 (e : Evidence) (c : Claim) :
    review check_46784262d050_20 e c = .supported ↔ supported check_46784262d050_20 e c :=
  supported_iff check_46784262d050_20 e c
example : tests check_46784262d050_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第二十九条（节选）　常务委员会根据需要可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_46784262d050_29 : Rule := ⟨"常务委员会根据需要", none, none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_46784262d050_29 (e : Evidence) (c : Claim) :
    review check_46784262d050_29 e c = .supported ↔ supported check_46784262d050_29 e c :=
  supported_iff check_46784262d050_29 e c
example : tests check_46784262d050_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第三十四条（节选）　常务委员会会议第一次审议地方性法规案时，专门委员会或者常务委员会组成人员五人以上认为制定该法规的必要性、可行性等方面存在重大问题，可以提出搁置审议的动议，
可选申请及提议
-/
def check_46784262d050_34 : Rule := ⟨"常务委员会会议第一次审议地方性法规案时，专门委员会或者常务委员会组成人员五人以上认为制定该法规的必要性、可行性等方面存在重大问题，", none, none, .request, "提出", "搁置审议的动议"⟩
theorem rule_46784262d050_34 (e : Evidence) (c : Claim) :
    review check_46784262d050_34 e c = .supported ↔ supported check_46784262d050_34 e c :=
  supported_iff check_46784262d050_34 e c
example : tests check_46784262d050_34 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第三十五条（节选）　暂不付表决的地方性法规案，其重大问题得到解决的，法制委员会可以提出书面建议，
可选申请及提议
-/
def check_46784262d050_35 : Rule := ⟨"暂不付表决的地方性法规案，其重大问题得到解决的，法制委员会", none, none, .request, "提出", "书面建议"⟩
theorem rule_46784262d050_35 (e : Evidence) (c : Claim) :
    review check_46784262d050_35 e c = .supported ↔ supported check_46784262d050_35 e c :=
  supported_iff check_46784262d050_35 e c
example : tests check_46784262d050_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四十一条（节选）　列入常务委员会会议议程审议的地方性法规案，搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_46784262d050_41 : Rule := ⟨"列入常务委员会会议议程审议的地方性法规案，搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_46784262d050_41 (e : Evidence) (c : Claim) :
    review check_46784262d050_41 e c = .supported ↔ supported check_46784262d050_41 e c :=
  supported_iff check_46784262d050_41 e c
example : tests check_46784262d050_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四十六条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_46784262d050_46 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_46784262d050_46 (e : Evidence) (c : Claim) :
    review check_46784262d050_46 e c = .supported ↔ supported check_46784262d050_46 e c :=
  supported_iff check_46784262d050_46 e c
example : tests check_46784262d050_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_46784262d050_47 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_46784262d050_47 (e : Evidence) (c : Claim) :
    review check_46784262d050_47 e c = .supported ↔ supported check_46784262d050_47 e c :=
  supported_iff check_46784262d050_47 e c
example : tests check_46784262d050_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第七十条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项在规定期限和范围内暂时调整或者暂时停止适用地方性法规的部分规定。
可选决策程序
-/
def check_46784262d050_70 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项在规定期限和范围内暂时调整或者暂时停止适用地方性法规的部分规定"⟩
theorem rule_46784262d050_70 (e : Evidence) (c : Claim) :
    review check_46784262d050_70 e c = .supported ↔ supported check_46784262d050_70 e c :=
  supported_iff check_46784262d050_70 e c
example : tests check_46784262d050_70 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第十条（节选）　在区人民代表大会代表选举期间，经区选举委员会批准，街道、乡镇、企业事业单位或者有关主管部门可以设立五人至十三人的选举工作组，
可选组织及规划
-/
def check_c4eb1675a11e_10 : Rule := ⟨"在区人民代表大会代表选举期间，经区选举委员会批准，街道、乡镇、企业事业单位或者有关主管部门", some "经区选举委员会批准", none, .organization, "设立", "五人至十三人的选举工作组"⟩
theorem rule_c4eb1675a11e_10 (e : Evidence) (c : Claim) :
    review check_c4eb1675a11e_10 e c = .supported ↔ supported check_c4eb1675a11e_10 e c :=
  supported_iff check_c4eb1675a11e_10 e c
example : tests check_c4eb1675a11e_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十四条（节选）　华侨在本市从事专业技术工作的，可以参加专业技术人员资格考试和专业技术职务任职资格评审，
可选议事与提交程序
-/
def check_16b1c498444e_14 : Rule := ⟨"华侨在本市从事专业技术工作的，", none, none, .convene, "参加", "专业技术人员资格考试和专业技术职务任职资格评审"⟩
theorem rule_16b1c498444e_14 (e : Evidence) (c : Claim) :
    review check_16b1c498444e_14 e c = .supported ↔ supported check_16b1c498444e_14 e c :=
  supported_iff check_16b1c498444e_14 e c
example : tests check_16b1c498444e_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十八条（节选）　华侨报考本市高中阶段学校，其本人报考时具有本市初中学籍，且其父（母）出国前具有本市户籍或者其直系亲属监护人具有本市户籍的，可以参加高中阶段招生考试，
可选议事与提交程序
-/
def check_16b1c498444e_18 : Rule := ⟨"华侨报考本市高中阶段学校，其本人报考时具有本市初中学籍，且其父（母）出国前具有本市户籍或者其直系亲属监护人具有本市户籍的，", none, none, .convene, "参加", "高中阶段招生考试"⟩
theorem rule_16b1c498444e_18 (e : Evidence) (c : Claim) :
    review check_16b1c498444e_18 e c = .supported ↔ supported check_16b1c498444e_18 e c :=
  supported_iff check_16b1c498444e_18 e c
example : tests check_16b1c498444e_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第十八条（节选）　在历史文化风貌区建设控制范围和风貌保护街坊内新建、扩建建筑，其建筑容积率受到限制的，可以按照城市规划实行异地补偿。
可选办理方式
-/
def check_2fb566997ab1_18 : Rule := ⟨"在历史文化风貌区建设控制范围和风貌保护街坊内新建、扩建建筑，其建筑容积率受到限制的，", none, some "按照城市规划", .method, "实行", "异地补偿"⟩
theorem rule_2fb566997ab1_18 (e : Evidence) (c : Claim) :
    review check_2fb566997ab1_18 e c = .supported ↔ supported check_2fb566997ab1_18 e c :=
  supported_iff check_2fb566997ab1_18 e c
example : tests check_2fb566997ab1_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第二十一条（节选）　生产、生活产生的废水、废气或者废渣等危害古树、名木和古树后续资源正常生长的，养护责任人可以要求有关责任单位或者个人采取措施，
可选申请及提议
-/
def check_494cf19965a3_21 : Rule := ⟨"生产、生活产生的废水、废气或者废渣等危害古树、名木和古树后续资源正常生长的，养护责任人", none, none, .request, "要求", "有关责任单位或者个人采取措施"⟩
theorem rule_494cf19965a3_21 (e : Evidence) (c : Claim) :
    review check_494cf19965a3_21 e c = .supported ↔ supported check_494cf19965a3_21 e c :=
  supported_iff check_494cf19965a3_21 e c
example : tests check_494cf19965a3_21 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第二十一条（节选）　台湾同胞投资者在本市共同居住的配偶、子女，在本市合法就业的台湾同胞在本市共同居住的配偶、子女，符合本市有关规定的可以参加本市城镇居民基本医疗保险。
可选议事与提交程序
-/
def check_be7c0a20b66a_21 : Rule := ⟨"台湾同胞投资者在本市共同居住的配偶、子女，在本市合法就业的台湾同胞在本市共同居住的配偶、子女，符合本市有关规定的", none, none, .convene, "参加", "本市城镇居民基本医疗保险"⟩
theorem rule_be7c0a20b66a_21 (e : Evidence) (c : Claim) :
    review check_be7c0a20b66a_21 e c = .supported ↔ supported check_be7c0a20b66a_21 e c :=
  supported_iff check_be7c0a20b66a_21 e c
example : tests check_be7c0a20b66a_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第三十四条（节选）　对于特别疑难、复杂、特殊的技术问题以及有较大争议的鉴定案件，办案机关可以委托司法鉴定专家委员会提供专家咨询意见。
可选委托、授权及邀请
-/
def check_48d2c42b3aa9_34 : Rule := ⟨"对于特别疑难、复杂、特殊的技术问题以及有较大争议的鉴定案件，办案机关", none, none, .entrust, "委托", "司法鉴定专家委员会提供专家咨询意见"⟩
theorem rule_48d2c42b3aa9_34 (e : Evidence) (c : Claim) :
    review check_48d2c42b3aa9_34 e c = .supported ↔ supported check_48d2c42b3aa9_34 e c :=
  supported_iff check_48d2c42b3aa9_34 e c
example : tests check_48d2c42b3aa9_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第十八条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织常务委员会组成人员和本级人民代表大会代表，
可选组织及规划
-/
def check_c63def2813fc_18 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_c63def2813fc_18 (e : Evidence) (c : Claim) :
    review check_c63def2813fc_18 e c = .supported ↔ supported check_c63def2813fc_18 e c :=
  supported_iff check_c63def2813fc_18 e c
example : tests check_c63def2813fc_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二十七条（节选）　必要时，主任会议可以决定将专题调查研究报告提请常务委员会审议。
可选决策程序
-/
def check_c63def2813fc_27 : Rule := ⟨"必要时，主任会议", some "必要时", none, .decision, "决定", "将专题调查研究报告提请常务委员会审议"⟩
theorem rule_c63def2813fc_27 (e : Evidence) (c : Claim) :
    review check_c63def2813fc_27 e c = .supported ↔ supported check_c63def2813fc_27 e c :=
  supported_iff check_c63def2813fc_27 e c
example : tests check_c63def2813fc_27 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六十二条（节选）　必要时，可以召开审议意见交办会。
可选议事与提交程序
-/
def check_c63def2813fc_62 : Rule := ⟨"必要时，", some "必要时", none, .convene, "召开", "审议意见交办会"⟩
theorem rule_c63def2813fc_62 (e : Evidence) (c : Claim) :
    review check_c63def2813fc_62 e c = .supported ↔ supported check_c63def2813fc_62 e c :=
  supported_iff check_c63def2813fc_62 e c
example : tests check_c63def2813fc_62 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六十六条（节选）　主任会议可以决定将人民政府、监察委员会、人民法院或者人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_c63def2813fc_66 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将人民政府、监察委员会、人民法院或者人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_c63def2813fc_66 (e : Evidence) (c : Claim) :
    review check_c63def2813fc_66 e c = .supported ↔ supported check_c63def2813fc_66 e c :=
  supported_iff check_c63def2813fc_66 e c
example : tests check_c63def2813fc_66 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第二十条（节选）　国家机关、学校、企业事业单位、民办非企业单位、社会团体、居民委员会、村民委员会以及其他组织，可以按照军营开放的要求，组织有关人员、学生、居民或者村民参观军营，
可选组织及规划
-/
def check_0da91c4e8402_20 : Rule := ⟨"国家机关、学校、企业事业单位、民办非企业单位、社会团体、居民委员会、村民委员会以及其他组织，", none, some "按照军营开放的要求", .organization, "组织", "有关人员、学生、居民或者村民参观军营"⟩
theorem rule_0da91c4e8402_20 (e : Evidence) (c : Claim) :
    review check_0da91c4e8402_20 e c = .supported ↔ supported check_0da91c4e8402_20 e c :=
  supported_iff check_0da91c4e8402_20 e c
example : tests check_0da91c4e8402_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第十二条（节选）　为了实施控制性详细规划，可以编制修建性详细规划。
可选组织及规划
-/
def check_f9563f9fdfd6_12 : Rule := ⟨"为了实施控制性详细规划，", none, none, .organization, "编制", "修建性详细规划"⟩
theorem rule_f9563f9fdfd6_12 (e : Evidence) (c : Claim) :
    review check_f9563f9fdfd6_12 e c = .supported ↔ supported check_f9563f9fdfd6_12 e c :=
  supported_iff check_f9563f9fdfd6_12 e c
example : tests check_f9563f9fdfd6_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第十四条（节选）　农村地区符合规划要求建设的学前教育与托育服务设施，可以依法使用农民集体所有土地。
可选办理方式
-/
def check_c1af9d7fab8a_14 : Rule := ⟨"农村地区符合规划要求建设的学前教育与托育服务设施，", none, some "依法", .method, "使用", "农民集体所有土地"⟩
theorem rule_c1af9d7fab8a_14 (e : Evidence) (c : Claim) :
    review check_c1af9d7fab8a_14 e c = .supported ↔ supported check_c1af9d7fab8a_14 e c :=
  supported_iff check_c1af9d7fab8a_14 e c
example : tests check_c1af9d7fab8a_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四十一条（节选）　符合条件的郊区幼儿园教师可以按照规定享受相应津贴、补贴。
可选办理方式
-/
def check_c1af9d7fab8a_41 : Rule := ⟨"符合条件的郊区幼儿园教师", none, some "按照规定", .method, "享受", "相应津贴、补贴"⟩
theorem rule_c1af9d7fab8a_41 (e : Evidence) (c : Claim) :
    review check_c1af9d7fab8a_41 e c = .supported ↔ supported check_c1af9d7fab8a_41 e c :=
  supported_iff check_c1af9d7fab8a_41 e c
example : tests check_c1af9d7fab8a_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十一条（节选）　人民检察院因办理案件需要，可以进行现场调查核实、固定收集证据，
可选办理方式
-/
def check_52431c4bad2c_31 : Rule := ⟨"人民检察院因办理案件需要，", none, none, .method, "进行", "现场调查核实、固定收集证据"⟩
theorem rule_52431c4bad2c_31 (e : Evidence) (c : Claim) :
    review check_52431c4bad2c_31 e c = .supported ↔ supported check_52431c4bad2c_31 e c :=
  supported_iff check_52431c4bad2c_31 e c
example : tests check_52431c4bad2c_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十九条（节选）　本市举行重要会议、重大活动的，市级负有安全生产监督管理职责的部门根据安全管理需要，经市人民政府批准，可以采取临时性安全管控措施，
可选办理方式
-/
def check_52431c4bad2c_69 : Rule := ⟨"本市举行重要会议、重大活动的，市级负有安全生产监督管理职责的部门根据安全管理需要，经市人民政府批准，", some "经市人民政府批准", none, .method, "采取", "临时性安全管控措施"⟩
theorem rule_52431c4bad2c_69 (e : Evidence) (c : Claim) :
    review check_52431c4bad2c_69 e c = .supported ↔ supported check_52431c4bad2c_69 e c :=
  supported_iff check_52431c4bad2c_69 e c
example : tests check_52431c4bad2c_69 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十条（节选）　市宗教团体可以按照有关规定，邀请以宗教教职人员身份来访的外国人在本市宗教活动场所讲经、讲道。
可选委托、授权及邀请
-/
def check_d24e8c610dab_50 : Rule := ⟨"市宗教团体", none, some "按照有关规定", .entrust, "邀请", "以宗教教职人员身份来访的外国人在本市宗教活动场所讲经、讲道"⟩
theorem rule_d24e8c610dab_50 (e : Evidence) (c : Claim) :
    review check_d24e8c610dab_50 e c = .supported ↔ supported check_d24e8c610dab_50 e c :=
  supported_iff check_d24e8c610dab_50 e c
example : tests check_d24e8c610dab_50 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第十六条（节选）　出资额或者与本社交易量（额）较大的成员按照章程规定，可以享有附加表决权。
可选办理方式
-/
def check_e04cbaf9dbe2_16 : Rule := ⟨"出资额或者与本社交易量（额）较大的成员按照章程规定，", none, none, .method, "享有", "附加表决权"⟩
theorem rule_e04cbaf9dbe2_16 (e : Evidence) (c : Claim) :
    review check_e04cbaf9dbe2_16 e c = .supported ↔ supported check_e04cbaf9dbe2_16 e c :=
  supported_iff check_e04cbaf9dbe2_16 e c
example : tests check_e04cbaf9dbe2_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十九条（节选）　在农民专业合作社工作的农业科技人员和大中专毕业生可以按照本市规定，参加城镇职工社会保险。
可选议事与提交程序
-/
def check_e04cbaf9dbe2_29 : Rule := ⟨"在农民专业合作社工作的农业科技人员和大中专毕业生", none, some "按照本市规定", .convene, "参加", "城镇职工社会保险"⟩
theorem rule_e04cbaf9dbe2_29 (e : Evidence) (c : Claim) :
    review check_e04cbaf9dbe2_29 e c = .supported ↔ supported check_e04cbaf9dbe2_29 e c :=
  supported_iff check_e04cbaf9dbe2_29 e c
example : tests check_e04cbaf9dbe2_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第四十八条（节选）　农民专业合作社与成员之间发生纠纷时，可以协商解决或者申请调解，
可选办理方式
-/
def check_e04cbaf9dbe2_48 : Rule := ⟨"农民专业合作社与成员之间发生纠纷时，", none, none, .method, "协商", "解决或者申请调解"⟩
theorem rule_e04cbaf9dbe2_48 (e : Evidence) (c : Claim) :
    review check_e04cbaf9dbe2_48 e c = .supported ↔ supported check_e04cbaf9dbe2_48 e c :=
  supported_iff check_e04cbaf9dbe2_48 e c
example : tests check_e04cbaf9dbe2_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第十条（节选）　各级侨联可以依法推荐归侨代表候选人。
可选申请及提议
-/
def check_ddbce27c6e02_10 : Rule := ⟨"各级侨联", none, some "依法", .request, "推荐", "归侨代表候选人"⟩
theorem rule_ddbce27c6e02_10 (e : Evidence) (c : Claim) :
    review check_ddbce27c6e02_10 e c = .supported ↔ supported check_ddbce27c6e02_10 e c :=
  supported_iff check_ddbce27c6e02_10 e c
example : tests check_ddbce27c6e02_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第三十条（节选）　市和区人民政府及其地震工作管理部门或者机构可以组织建立地震灾害救援志愿者队伍，
可选组织及规划
-/
def check_5883591698f6_30 : Rule := ⟨"市和区人民政府及其地震工作管理部门或者机构", none, none, .organization, "组织", "建立地震灾害救援志愿者队伍"⟩
theorem rule_5883591698f6_30 (e : Evidence) (c : Claim) :
    review check_5883591698f6_30 e c = .supported ↔ supported check_5883591698f6_30 e c :=
  supported_iff check_5883591698f6_30 e c
example : tests check_5883591698f6_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第十条（节选）　主管机关认为按照申请的起止时间、地点、行进路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的起止时间、地点、行进路线，
可选决策程序
-/
def check_eb353d980f9d_10 : Rule := ⟨"主管机关认为按照申请的起止时间、地点、行进路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，", none, none, .decision, "变更", "举行集会、游行、示威的起止时间、地点、行进路线"⟩
theorem rule_eb353d980f9d_10 (e : Evidence) (c : Claim) :
    review check_eb353d980f9d_10 e c = .supported ↔ supported check_eb353d980f9d_10 e c :=
  supported_iff check_eb353d980f9d_10 e c
example : tests check_eb353d980f9d_10 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第十九条（节选）　开展其他审计，可以进行实施审计的公示。
可选办理方式
-/
def check_6bc15019d46f_19 : Rule := ⟨"开展其他审计，", none, none, .method, "进行", "实施审计的公示"⟩
theorem rule_6bc15019d46f_19 (e : Evidence) (c : Claim) :
    review check_6bc15019d46f_19 e c = .supported ↔ supported check_6bc15019d46f_19 e c :=
  supported_iff check_6bc15019d46f_19 e c
example : tests check_6bc15019d46f_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第三十条（节选）　获得全国和市级民族团结进步先进称号的个人，可以分别享受市级劳动模范和区、局级先进工作者的待遇。
可选办理方式
-/
def check_6ff44c957235_30 : Rule := ⟨"获得全国和市级民族团结进步先进称号的个人，", none, some "分别", .method, "享受", "市级劳动模范和区、局级先进工作者的待遇"⟩
theorem rule_6ff44c957235_30 (e : Evidence) (c : Claim) :
    review check_6ff44c957235_30 e c = .supported ↔ supported check_6ff44c957235_30 e c :=
  supported_iff check_6ff44c957235_30 e c
example : tests check_6ff44c957235_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第七十条（节选）　在本市就业的灵活就业人员，可以按照国家和本市有关规定参加社会保险，
可选议事与提交程序
-/
def check_cec54cbf2876_70 : Rule := ⟨"在本市就业的灵活就业人员，", none, some "按照国家和本市有关规定", .convene, "参加", "社会保险"⟩
theorem rule_cec54cbf2876_70 (e : Evidence) (c : Claim) :
    review check_cec54cbf2876_70 e c = .supported ↔ supported check_cec54cbf2876_70 e c :=
  supported_iff check_cec54cbf2876_70 e c
example : tests check_cec54cbf2876_70 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第十九条（节选）　志愿者、志愿服务组织、志愿服务对象可以根据需要签订协议，
可选办理方式
-/
def check_bfa4b7a34e12_19 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象", none, some "根据需要", .method, "签订", "协议"⟩
theorem rule_bfa4b7a34e12_19 (e : Evidence) (c : Claim) :
    review check_bfa4b7a34e12_19 e c = .supported ↔ supported check_bfa4b7a34e12_19 e c :=
  supported_iff check_bfa4b7a34e12_19 e c
example : tests check_bfa4b7a34e12_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第二十二条（节选）　对志愿者在从事志愿服务活动中由本人所支出的交通、误餐等费用，志愿服务组织可以给予适当的补贴。
可选办理方式
-/
def check_bfa4b7a34e12_22 : Rule := ⟨"对志愿者在从事志愿服务活动中由本人所支出的交通、误餐等费用，志愿服务组织", none, none, .method, "给予", "适当的补贴"⟩
theorem rule_bfa4b7a34e12_22 (e : Evidence) (c : Claim) :
    review check_bfa4b7a34e12_22 e c = .supported ↔ supported check_bfa4b7a34e12_22 e c :=
  supported_iff check_bfa4b7a34e12_22 e c
example : tests check_bfa4b7a34e12_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第三十四条（节选）　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以自行协商解决或者由志愿服务行业组织、人民调解组织主持调解，
可选办理方式
-/
def check_bfa4b7a34e12_34 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，", none, some "自行", .method, "协商", "解决或者由志愿服务行业组织、人民调解组织主持调解"⟩
theorem rule_bfa4b7a34e12_34 (e : Evidence) (c : Claim) :
    review check_bfa4b7a34e12_34 e c = .supported ↔ supported check_bfa4b7a34e12_34 e c :=
  supported_iff check_bfa4b7a34e12_34 e c
example : tests check_bfa4b7a34e12_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第三十二条（节选）　本市仲裁机构和境外仲裁业务机构委派出境参与仲裁程序和参加仲裁相关会议、访问、交流等活动的境内仲裁从业人员，可以按照规定享受出入境证件办理便利。
可选办理方式
-/
def check_901fbde0c448_32 : Rule := ⟨"本市仲裁机构和境外仲裁业务机构委派出境参与仲裁程序和参加仲裁相关会议、访问、交流等活动的境内仲裁从业人员，", none, some "按照规定", .method, "享受", "出入境证件办理便利"⟩
theorem rule_901fbde0c448_32 (e : Evidence) (c : Claim) :
    review check_901fbde0c448_32 e c = .supported ↔ supported check_901fbde0c448_32 e c :=
  supported_iff check_901fbde0c448_32 e c
example : tests check_901fbde0c448_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第三十二条（节选）　本市财政资金保障运行的公共管理和服务机构为依法履行职责，可以申请采购非公共数据。
可选申请及提议
-/
def check_73ae098bb7c2_32 : Rule := ⟨"本市财政资金保障运行的公共管理和服务机构为依法履行职责，", none, none, .request, "申请", "采购非公共数据"⟩
theorem rule_73ae098bb7c2_32 (e : Evidence) (c : Claim) :
    review check_73ae098bb7c2_32 e c = .supported ↔ supported check_73ae098bb7c2_32 e c :=
  supported_iff check_73ae098bb7c2_32 e c
example : tests check_73ae098bb7c2_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第十一条（节选）　各省、自治区、直辖市的旅行社可以组织当地旅游团队直接来本市进行旅游活动。
可选组织及规划
-/
def check_e522a675232f_11 : Rule := ⟨"各省、自治区、直辖市的旅行社", none, none, .organization, "组织", "当地旅游团队直接来本市进行旅游活动"⟩
theorem rule_e522a675232f_11 (e : Evidence) (c : Claim) :
    review check_e522a675232f_11 e c = .supported ↔ supported check_e522a675232f_11 e c :=
  supported_iff check_e522a675232f_11 e c
example : tests check_e522a675232f_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第二十五条（节选）　在本市举办重大节庆、赛事、会展等活动，市旅游行政管理部门可以根据需要制定旅游住宿保障方案，
可选组织及规划
-/
def check_e522a675232f_25 : Rule := ⟨"在本市举办重大节庆、赛事、会展等活动，市旅游行政管理部门", none, some "根据需要", .organization, "制定", "旅游住宿保障方案"⟩
theorem rule_e522a675232f_25 (e : Evidence) (c : Claim) :
    review check_e522a675232f_25 e c = .supported ↔ supported check_e522a675232f_25 e c :=
  supported_iff check_e522a675232f_25 e c
example : tests check_e522a675232f_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第五十二条（节选）　本市推行旅游经营者责任险统保制度，相关行业协会可以组织本市旅游经营者及外省市旅游经营者在沪分支机构集中投保相关责任险。
可选组织及规划
-/
def check_e522a675232f_52 : Rule := ⟨"本市推行旅游经营者责任险统保制度，相关行业协会", none, none, .organization, "组织", "本市旅游经营者及外省市旅游经营者在沪分支机构集中投保相关责任险"⟩
theorem rule_e522a675232f_52 (e : Evidence) (c : Claim) :
    review check_e522a675232f_52 e c = .supported ↔ supported check_e522a675232f_52 e c :=
  supported_iff check_e522a675232f_52 e c
example : tests check_e522a675232f_52 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第九条（节选）　为适应本市经济社会高质量发展，对需要在农业、工业、服务业、社会事业等领域满足本市自然条件、风俗习惯等特殊技术要求的，市标准化行政主管部门可以制定地方标准。
可选组织及规划
-/
def check_d4b3f4024383_9 : Rule := ⟨"为适应本市经济社会高质量发展，对需要在农业、工业、服务业、社会事业等领域满足本市自然条件、风俗习惯等特殊技术要求的，市标准化行政主管部门", none, none, .organization, "制定", "地方标准"⟩
theorem rule_d4b3f4024383_9 (e : Evidence) (c : Claim) :
    review check_d4b3f4024383_9 e c = .supported ↔ supported check_d4b3f4024383_9 e c :=
  supported_iff check_d4b3f4024383_9 e c
example : tests check_d4b3f4024383_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七十九条（节选）　人民法院对拖欠中小民营经济组织账款案件依法及时立案、审理、执行，可以根据自愿和合法的原则进行调解，
可选办理方式
-/
def check_c452535b2b0c_79 : Rule := ⟨"人民法院对拖欠中小民营经济组织账款案件依法及时立案、审理、执行，", none, some "根据自愿和合法的原则", .method, "进行", "调解"⟩
theorem rule_c452535b2b0c_79 (e : Evidence) (c : Claim) :
    review check_c452535b2b0c_79 e c = .supported ↔ supported check_c452535b2b0c_79 e c :=
  supported_iff check_c452535b2b0c_79 e c
example : tests check_c452535b2b0c_79 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第十九条（节选）　市人民政府和经市人民政府批准的区人民政府可以组织防空警报试鸣。
可选组织及规划
-/
def check_aca421d320bd_19 : Rule := ⟨"市人民政府和经市人民政府批准的区人民政府", none, none, .organization, "组织", "防空警报试鸣"⟩
theorem rule_aca421d320bd_19 (e : Evidence) (c : Claim) :
    review check_aca421d320bd_19 e c = .supported ↔ supported check_aca421d320bd_19 e c :=
  supported_iff check_aca421d320bd_19 e c
example : tests check_aca421d320bd_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第十九条（节选）　对行动不便的老年人、残疾人、重病患者等受援人，法律援助机构可以提供上门服务。
可选办理方式
-/
def check_3d46e120560d_19 : Rule := ⟨"对行动不便的老年人、残疾人、重病患者等受援人，法律援助机构", none, none, .method, "提供", "上门服务"⟩
theorem rule_3d46e120560d_19 (e : Evidence) (c : Claim) :
    review check_3d46e120560d_19 e c = .supported ↔ supported check_3d46e120560d_19 e c :=
  supported_iff check_3d46e120560d_19 e c
example : tests check_3d46e120560d_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第五十九条（节选）　对于符合规定的消费争议，人民法院、仲裁机构等可以依法采取便捷的方式予以处理。
可选办理方式
-/
def check_f4f5dee5a30b_59 : Rule := ⟨"对于符合规定的消费争议，人民法院、仲裁机构等", none, some "依法", .method, "采取", "便捷的方式予以处理"⟩
theorem rule_f4f5dee5a30b_59 (e : Evidence) (c : Claim) :
    review check_f4f5dee5a30b_59 e c = .supported ↔ supported check_f4f5dee5a30b_59 e c :=
  supported_iff check_f4f5dee5a30b_59 e c
example : tests check_f4f5dee5a30b_59 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二十三条（节选）　清真食品的生产者，经营者可以依法享受税收减免的优惠措施。
可选办理方式
-/
def check_75d74e810280_23 : Rule := ⟨"清真食品的生产者，经营者", none, some "依法", .method, "享受", "税收减免的优惠措施"⟩
theorem rule_75d74e810280_23 (e : Evidence) (c : Claim) :
    review check_75d74e810280_23 e c = .supported ↔ supported check_75d74e810280_23 e c :=
  supported_iff check_75d74e810280_23 e c
example : tests check_75d74e810280_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第十条（节选）　开发区内可以举办从事新兴技术研究、开发、中试、生产、应用、服务或与其配套的各类企业事业单位。
可选组织及规划
-/
def check_572b20767c6d_10 : Rule := ⟨"开发区内", none, none, .organization, "举办", "从事新兴技术研究、开发、中试、生产、应用、服务或与其配套的各类企业事业单位"⟩
theorem rule_572b20767c6d_10 (e : Evidence) (c : Claim) :
    review check_572b20767c6d_10 e c = .supported ↔ supported check_572b20767c6d_10 e c :=
  supported_iff check_572b20767c6d_10 e c
example : tests check_572b20767c6d_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第五十五条（节选）　市人民政府可以根据本条例有关规定制定具体实施办法。
可选组织及规划
-/
def check_a75a1106ebe2_55 : Rule := ⟨"市人民政府", none, some "根据本条例有关规定", .organization, "制定", "具体实施办法"⟩
theorem rule_a75a1106ebe2_55 (e : Evidence) (c : Claim) :
    review check_a75a1106ebe2_55 e c = .supported ↔ supported check_a75a1106ebe2_55 e c :=
  supported_iff check_a75a1106ebe2_55 e c
example : tests check_a75a1106ebe2_55 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第十条（节选）　居（村）民综合文化活动室可以结合各自特点，实行居民自我管理，
可选办理方式
-/
def check_4634fbdddd88_10 : Rule := ⟨"居（村）民综合文化活动室", none, some "结合各自特点", .method, "实行", "居民自我管理"⟩
theorem rule_4634fbdddd88_10 (e : Evidence) (c : Claim) :
    review check_4634fbdddd88_10 e c = .supported ↔ supported check_4634fbdddd88_10 e c :=
  supported_iff check_4634fbdddd88_10 e c
example : tests check_4634fbdddd88_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三十四条（节选）　专业性强、技术要求高的项目，可以委托具备相应能力的相关部门或社会机构负责具体执行。
可选委托、授权及邀请
-/
def check_ed8919f13dc8_34 : Rule := ⟨"专业性强、技术要求高的项目，", none, none, .entrust, "委托", "具备相应能力的相关部门或社会机构负责具体执行"⟩
theorem rule_ed8919f13dc8_34 (e : Evidence) (c : Claim) :
    review check_ed8919f13dc8_34 e c = .supported ↔ supported check_ed8919f13dc8_34 e c :=
  supported_iff check_ed8919f13dc8_34 e c
example : tests check_ed8919f13dc8_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二十五条（节选）　外商在开发区内可以按照统一规划，投资开发场地，
可选组织及规划
-/
def check_7e9c7fa3b794_25 : Rule := ⟨"外商在开发区内", none, some "按照统一规划", .organization, "投资", "开发场地"⟩
theorem rule_7e9c7fa3b794_25 (e : Evidence) (c : Claim) :
    review check_7e9c7fa3b794_25 e c = .supported ↔ supported check_7e9c7fa3b794_25 e c :=
  supported_iff check_7e9c7fa3b794_25 e c
example : tests check_7e9c7fa3b794_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三十九条（节选）　卫生执法人员在监督检查中，认为有可能引起急性职业中毒事故的，可以采取控制措施。
可选办理方式
-/
def check_7e65e32e17f3_39 : Rule := ⟨"卫生执法人员在监督检查中，认为有可能引起急性职业中毒事故的，", none, none, .method, "采取", "控制措施"⟩
theorem rule_7e65e32e17f3_39 (e : Evidence) (c : Claim) :
    review check_7e65e32e17f3_39 e c = .supported ↔ supported check_7e65e32e17f3_39 e c :=
  supported_iff check_7e65e32e17f3_39 e c
example : tests check_7e65e32e17f3_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第二十四条（节选）　职工代表大会可以设立若干民主管理专门小组（委员会），
可选组织及规划
-/
def check_2e3e8cbd58a1_24 : Rule := ⟨"职工代表大会", none, none, .organization, "设立", "若干民主管理专门小组（委员会）"⟩
theorem rule_2e3e8cbd58a1_24 (e : Evidence) (c : Claim) :
    review check_2e3e8cbd58a1_24 e c = .supported ↔ supported check_2e3e8cbd58a1_24 e c :=
  supported_iff check_2e3e8cbd58a1_24 e c
example : tests check_2e3e8cbd58a1_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第三十条（节选）　本市计量协会是计量行业的自律组织，可以开展计量培训、计量咨询和发布计量信息等活动，
可选组织及规划
-/
def check_65e3201e740e_30 : Rule := ⟨"本市计量协会是计量行业的自律组织，", none, none, .organization, "开展", "计量培训、计量咨询和发布计量信息等活动"⟩
theorem rule_65e3201e740e_30 (e : Evidence) (c : Claim) :
    review check_65e3201e740e_30 e c = .supported ↔ supported check_65e3201e740e_30 e c :=
  supported_iff check_65e3201e740e_30 e c
example : tests check_65e3201e740e_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第十四条（节选）　办理遗体捐献登记手续后，捐献人可以变更登记内容或者撤销登记。
可选决策程序
-/
def check_ab8a3b0368e8_14 : Rule := ⟨"办理遗体捐献登记手续后，捐献人", none, none, .decision, "变更", "登记内容或者撤销登记"⟩
theorem rule_ab8a3b0368e8_14 (e : Evidence) (c : Claim) :
    review check_ab8a3b0368e8_14 e c = .supported ↔ supported check_ab8a3b0368e8_14 e c :=
  supported_iff check_ab8a3b0368e8_14 e c
example : tests check_ab8a3b0368e8_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第十七条（节选）　市交通管理部门可以组织有关部门、第三方机构和专家对作业方案进行技术评估，
可选组织及规划
-/
def check_3e5067337c17_17 : Rule := ⟨"市交通管理部门", none, none, .organization, "组织", "有关部门、第三方机构和专家对作业方案进行技术评估"⟩
theorem rule_3e5067337c17_17 (e : Evidence) (c : Claim) :
    review check_3e5067337c17_17 e c = .supported ↔ supported check_3e5067337c17_17 e c :=
  supported_iff check_3e5067337c17_17 e c
example : tests check_3e5067337c17_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第二十四条（节选）　对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，市和区、县文化行政管理部门可以制定专项保护规划，
可选组织及规划
-/
def check_866ab8169fa6_24 : Rule := ⟨"对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，市和区、县文化行政管理部门", none, none, .organization, "制定", "专项保护规划"⟩
theorem rule_866ab8169fa6_24 (e : Evidence) (c : Claim) :
    review check_866ab8169fa6_24 e c = .supported ↔ supported check_866ab8169fa6_24 e c :=
  supported_iff check_866ab8169fa6_24 e c
example : tests check_866ab8169fa6_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第四十条（节选）　未成年学生实施严重不良行为，学校可以依照本条例第三十二条的规定采取相应的管理教育措施，
可选办理方式
-/
def check_861079669184_40 : Rule := ⟨"未成年学生实施严重不良行为，学校", none, some "依照本条例第三十二条的规定", .method, "采取", "相应的管理教育措施"⟩
theorem rule_861079669184_40 (e : Evidence) (c : Claim) :
    review check_861079669184_40 e c = .supported ↔ supported check_861079669184_40 e c :=
  supported_iff check_861079669184_40 e c
example : tests check_861079669184_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第二十二条（节选）　吸收与创新的成果或者产品，可以申请各级科技成果奖项。
可选申请及提议
-/
def check_c7d5c65f8696_22 : Rule := ⟨"吸收与创新的成果或者产品，", none, none, .request, "申请", "各级科技成果奖项"⟩
theorem rule_c7d5c65f8696_22 (e : Evidence) (c : Claim) :
    review check_c7d5c65f8696_22 e c = .supported ↔ supported check_c7d5c65f8696_22 e c :=
  supported_iff check_c7d5c65f8696_22 e c
example : tests check_c7d5c65f8696_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
