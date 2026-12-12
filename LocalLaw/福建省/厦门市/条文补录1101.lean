import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第十五条（节选）　市人大常委会和各区人大常委会应当加强代表履职学习培训，保障代表知情知政，提升代表吸纳民意、汇集民智的能力，支持和协助代表提出高质量的建议、批评和意见。
并列四项任务
-/
def check_f8b6c7fc22d6_15 : Rule := ⟨"市人大常委会和各区人大常委会", "加强代表履职学习培训", "保障代表知情知政", ["提升代表吸纳民意、汇集民智的能力", "支持和协助代表提出高质量的建议、批评和意见"]⟩
theorem rule_f8b6c7fc22d6_15 (x : Record) :
    review check_f8b6c7fc22d6_15 x = .missing ↔ gap check_f8b6c7fc22d6_15 x :=
  missing_iff check_f8b6c7fc22d6_15 x
example : tests check_f8b6c7fc22d6_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十五条（节选）　市人大常委会应当加强对代表建议、批评和意见办理工作的监督，督促承办单位认真研究办理，做好答复意见的落实工作。
并列三项任务
-/
def check_f8b6c7fc22d6_35 : Rule := ⟨"市人大常委会", "加强对代表建议、批评和意见办理工作的监督", "督促承办单位认真研究办理", ["做好答复意见的落实工作"]⟩
theorem rule_f8b6c7fc22d6_35 (x : Record) :
    review check_f8b6c7fc22d6_35 x = .missing ↔ gap check_f8b6c7fc22d6_35 x :=
  missing_iff check_f8b6c7fc22d6_35 x
example : tests check_f8b6c7fc22d6_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第五十四条（节选）　市、区人民政府应当建立工程建设领域信息共享、工作配合、监管联动机制和查处违法建设信息抄告反馈制度，记录和查处违反城乡规划的建设活动。
并列两项任务
-/
def check_480b70ef33e5_54 : Rule := ⟨"市、区人民政府", "建立工程建设领域信息共享、工作配合、监管联动机制和查处违法建设信息抄告反馈制度", "记录和查处违反城乡规划的建设活动", []⟩
theorem rule_480b70ef33e5_54 (x : Record) :
    review check_480b70ef33e5_54 x = .missing ↔ gap check_480b70ef33e5_54 x :=
  missing_iff check_480b70ef33e5_54 x
example : tests check_480b70ef33e5_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第二十六条（节选）　市、区民政部门应当健全投诉举报核查制度，公开最低生活保障监督咨询和举报投诉电话，并设置互联网举报投诉窗口。
并列三项任务
-/
def check_1ae0a8d58382_26 : Rule := ⟨"市、区民政部门", "健全投诉举报核查制度", "公开最低生活保障监督咨询和举报投诉电话", ["并设置互联网举报投诉窗口"]⟩
theorem rule_1ae0a8d58382_26 (x : Record) :
    review check_1ae0a8d58382_26 x = .missing ↔ gap check_1ae0a8d58382_26 x :=
  missing_iff check_1ae0a8d58382_26 x
example : tests check_1ae0a8d58382_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第五条（节选）　航运相关行业协会应当制定行业自律规定，加强对会员的海上交通安全宣传培训。
并列两项任务
-/
def check_476dde04e2fc_5 : Rule := ⟨"航运相关行业协会", "制定行业自律规定", "加强对会员的海上交通安全宣传培训", []⟩
theorem rule_476dde04e2fc_5 (x : Record) :
    review check_476dde04e2fc_5 x = .missing ↔ gap check_476dde04e2fc_5 x :=
  missing_iff check_476dde04e2fc_5 x
example : tests check_476dde04e2fc_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二十九条（节选）　市、区人民政府应当健全乡镇船舶安全管理责任体系，协调有关部门共同做好乡镇船舶安全管理工作。
并列两项任务
-/
def check_476dde04e2fc_29 : Rule := ⟨"市、区人民政府", "健全乡镇船舶安全管理责任体系", "协调有关部门共同做好乡镇船舶安全管理工作", []⟩
theorem rule_476dde04e2fc_29 (x : Record) :
    review check_476dde04e2fc_29 x = .missing ↔ gap check_476dde04e2fc_29 x :=
  missing_iff check_476dde04e2fc_29 x
example : tests check_476dde04e2fc_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第五十二条（节选）　停泊休闲船舶的码头（设施）经营人应当维护码头（设施）秩序，保障乘客上下船安全。
并列两项任务
-/
def check_476dde04e2fc_52 : Rule := ⟨"停泊休闲船舶的码头（设施）经营人", "维护码头（设施）秩序", "保障乘客上下船安全", []⟩
theorem rule_476dde04e2fc_52 (x : Record) :
    review check_476dde04e2fc_52 x = .missing ↔ gap check_476dde04e2fc_52 x :=
  missing_iff check_476dde04e2fc_52 x
example : tests check_476dde04e2fc_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第五条（节选）　市、区人民政府应当统筹推进近岸海域污染防治、生态保护修复和岸滩环境整治，实施一体化保护和综合治理，推动环湾片区产业结构优化与绿色低碳转型，提升全域美丽海湾建设成效。
并列四项任务
-/
def check_e3ad5a99602b_5 : Rule := ⟨"市、区人民政府", "统筹推进近岸海域污染防治、生态保护修复和岸滩环境整治", "实施一体化保护和综合治理", ["推动环湾片区产业结构优化与绿色低碳转型", "提升全域美丽海湾建设成效"]⟩
theorem rule_e3ad5a99602b_5 (x : Record) :
    review check_e3ad5a99602b_5 x = .missing ↔ gap check_e3ad5a99602b_5 x :=
  missing_iff check_e3ad5a99602b_5 x
example : tests check_e3ad5a99602b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十九条（节选）　市、区人民政府及有关部门应当健全完善海上执法联动协作机制，组织开展海上联合执法，加强监测数据、执法信息等海洋生态环境管理信息共享，提高海洋生态环境保护综合管理水平。
并列四项任务
-/
def check_e3ad5a99602b_29 : Rule := ⟨"市、区人民政府及有关部门", "健全完善海上执法联动协作机制", "组织开展海上联合执法", ["加强监测数据、执法信息等海洋生态环境管理信息共享", "提高海洋生态环境保护综合管理水平"]⟩
theorem rule_e3ad5a99602b_29 (x : Record) :
    review check_e3ad5a99602b_29 x = .missing ↔ gap check_e3ad5a99602b_29 x :=
  missing_iff check_e3ad5a99602b_29 x
example : tests check_e3ad5a99602b_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第六条（节选）　市、区人民政府应当推进绿色技术创新，支持生态环境保护科学技术研究、开发和应用，促进循环经济的发展，鼓励企业提高资源、能源利用效率，推进资源的全面节约和循环利用。
并列五项任务
-/
def check_993539fdd7ec_6 : Rule := ⟨"市、区人民政府", "推进绿色技术创新", "支持生态环境保护科学技术研究、开发和应用", ["促进循环经济的发展", "鼓励企业提高资源、能源利用效率", "推进资源的全面节约和循环利用"]⟩
theorem rule_993539fdd7ec_6 (x : Record) :
    review check_993539fdd7ec_6 x = .missing ↔ gap check_993539fdd7ec_6 x :=
  missing_iff check_993539fdd7ec_6 x
example : tests check_993539fdd7ec_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第四十八条（节选）　市、区人民政府应当采取措施推进固体废物的减量化、资源化和无害化，建立固体废物收集、运输、处理、资源化再利用管理体系，统筹建设固体废物消纳场所。
并列三项任务
-/
def check_993539fdd7ec_48 : Rule := ⟨"市、区人民政府", "采取措施推进固体废物的减量化、资源化和无害化", "建立固体废物收集、运输、处理、资源化再利用管理体系", ["统筹建设固体废物消纳场所"]⟩
theorem rule_993539fdd7ec_48 (x : Record) :
    review check_993539fdd7ec_48 x = .missing ↔ gap check_993539fdd7ec_48 x :=
  missing_iff check_993539fdd7ec_48 x
example : tests check_993539fdd7ec_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
