import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第十七条（节选）　经听证机构同意，陈述人可以委托他人出席听证会或者提供书面陈述材料。
可选委托、授权及邀请
-/
def check_4c4d338f2d56_17 : Rule := ⟨"经听证机构同意，陈述人", some "经听证机构同意", none, .entrust, "委托", "他人出席听证会或者提供书面陈述材料"⟩
theorem rule_4c4d338f2d56_17 (e : Evidence) (c : Claim) :
    review check_4c4d338f2d56_17 e c = .supported ↔ supported check_4c4d338f2d56_17 e c :=
  supported_iff check_4c4d338f2d56_17 e c
example : tests check_4c4d338f2d56_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第十九条（节选）　听证机构可以根据本条例的规定和每次听证会的情况制定具体的听证办法。
可选组织及规划
-/
def check_4c4d338f2d56_19 : Rule := ⟨"听证机构", none, some "根据本条例的规定和每次听证会的情况", .organization, "制定", "具体的听证办法"⟩
theorem rule_4c4d338f2d56_19 (e : Evidence) (c : Claim) :
    review check_4c4d338f2d56_19 e c = .supported ↔ supported check_4c4d338f2d56_19 e c :=
  supported_iff check_4c4d338f2d56_19 e c
example : tests check_4c4d338f2d56_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第十一条（节选）　经常务委员会同意或者推荐，市人民政府及其组成部门、市中级人民法院、市人民检察院可以邀请代表担任特邀咨询员、廉政监督员、邀请代表旁听审理重大案件及进行其他联系代表活动，
可选委托、授权及邀请
-/
def check_a6ad4f9b4303_11 : Rule := ⟨"经常务委员会同意或者推荐，市人民政府及其组成部门、市中级人民法院、市人民检察院", none, none, .entrust, "邀请", "代表担任特邀咨询员、廉政监督员、邀请代表旁听审理重大案件及进行其他联系代表活动"⟩
theorem rule_a6ad4f9b4303_11 (e : Evidence) (c : Claim) :
    review check_a6ad4f9b4303_11 e c = .supported ↔ supported check_a6ad4f9b4303_11 e c :=
  supported_iff check_a6ad4f9b4303_11 e c
example : tests check_a6ad4f9b4303_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第十四条（节选）　常务委员会统一安排的代表视察活动，可以委托各区人民代表大会常务委员会或者有关专门委员会和工作机构组织实施。
可选委托、授权及邀请
-/
def check_a6ad4f9b4303_14 : Rule := ⟨"常务委员会统一安排的代表视察活动，", none, none, .entrust, "委托", "各区人民代表大会常务委员会或者有关专门委员会和工作机构组织实施"⟩
theorem rule_a6ad4f9b4303_14 (e : Evidence) (c : Claim) :
    review check_a6ad4f9b4303_14 e c = .supported ↔ supported check_a6ad4f9b4303_14 e c :=
  supported_iff check_a6ad4f9b4303_14 e c
example : tests check_a6ad4f9b4303_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第二十四条（节选）　租赁保障性住房的住房困难家庭或者单身居民，因经济原因缴纳租金确有困难的，可以申请缓缴、减缴或者免缴租金。
可选申请及提议
-/
def check_7257f4aa1490_24 : Rule := ⟨"租赁保障性住房的住房困难家庭或者单身居民，因经济原因缴纳租金确有困难的，", none, none, .request, "申请", "缓缴、减缴或者免缴租金"⟩
theorem rule_7257f4aa1490_24 (e : Evidence) (c : Claim) :
    review check_7257f4aa1490_24 e c = .supported ↔ supported check_7257f4aa1490_24 e c :=
  supported_iff check_7257f4aa1490_24 e c
example : tests check_7257f4aa1490_24 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第四十条（节选）　享受住房保障的家庭或者单身居民，经市主管部门审核符合规定条件的，可以申请变更住房保障方式。
可选申请及提议
-/
def check_7257f4aa1490_40 : Rule := ⟨"享受住房保障的家庭或者单身居民，经市主管部门审核符合规定条件的，", none, none, .request, "申请", "变更住房保障方式"⟩
theorem rule_7257f4aa1490_40 (e : Evidence) (c : Claim) :
    review check_7257f4aa1490_40 e c = .supported ↔ supported check_7257f4aa1490_40 e c :=
  supported_iff check_7257f4aa1490_40 e c
example : tests check_7257f4aa1490_40 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第五十四条（节选）　市人民政府可以根据本条例的规定制定相应的实施办法。
可选组织及规划
-/
def check_e77d893e5646_54 : Rule := ⟨"市人民政府", none, some "根据本条例的规定", .organization, "制定", "相应的实施办法"⟩
theorem rule_e77d893e5646_54 (e : Evidence) (c : Claim) :
    review check_e77d893e5646_54 e c = .supported ↔ supported check_e77d893e5646_54 e c :=
  supported_iff check_e77d893e5646_54 e c
example : tests check_e77d893e5646_54 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十二条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用法规的部分规定。
可选决策程序
-/
def check_eed50226ea34_12 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用法规的部分规定"⟩
theorem rule_eed50226ea34_12 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_12 e c = .supported ↔ supported check_eed50226ea34_12 e c :=
  supported_iff check_eed50226ea34_12 e c
example : tests check_eed50226ea34_12 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第二十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_eed50226ea34_26 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_eed50226ea34_26 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_26 e c = .supported ↔ supported check_eed50226ea34_26 e c :=
  supported_iff check_eed50226ea34_26 e c
example : tests check_eed50226ea34_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十五条（节选）　分组会议审议法规案时，召集人可以要求提案人、市人民代表大会有关专门委员会、常务委员会工作机构就法规案有关问题作补充说明。
可选申请及提议
-/
def check_eed50226ea34_45 : Rule := ⟨"分组会议审议法规案时，召集人", none, none, .request, "要求", "提案人、市人民代表大会有关专门委员会、常务委员会工作机构就法规案有关问题作补充说明"⟩
theorem rule_eed50226ea34_45 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_45 e c = .supported ↔ supported check_eed50226ea34_45 e c :=
  supported_iff check_eed50226ea34_45 e c
example : tests check_eed50226ea34_45 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十六条（节选）　列入常务委员会会议议程的法规案，经主任会议决定，可以采用联组审议的方式进行审议，
可选办理方式
-/
def check_eed50226ea34_46 : Rule := ⟨"列入常务委员会会议议程的法规案，经主任会议决定，", some "经主任会议决定", none, .method, "采用", "联组审议的方式进行审议"⟩
theorem rule_eed50226ea34_46 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_46 e c = .supported ↔ supported check_eed50226ea34_46 e c :=
  supported_iff check_eed50226ea34_46 e c
example : tests check_eed50226ea34_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第五十六条（节选）　常务委员会会议审议法规案，组成人员就有关事项或者条款出现重大意见分歧时，经主任会议决定，可以提请常务委员会会议对有关事项或者条款进行单独表决。
可选议事与提交程序
-/
def check_eed50226ea34_56 : Rule := ⟨"常务委员会会议审议法规案，组成人员就有关事项或者条款出现重大意见分歧时，经主任会议决定，", some "经主任会议决定", none, .convene, "提请", "常务委员会会议对有关事项或者条款进行单独表决"⟩
theorem rule_eed50226ea34_56 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_56 e c = .supported ↔ supported check_eed50226ea34_56 e c :=
  supported_iff check_eed50226ea34_56 e c
example : tests check_eed50226ea34_56 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第五十七条（节选）　对本市多项法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_eed50226ea34_57 : Rule := ⟨"对本市多项法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_eed50226ea34_57 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_57 e c = .supported ↔ supported check_eed50226ea34_57 e c :=
  supported_iff check_eed50226ea34_57 e c
example : tests check_eed50226ea34_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第五十九条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、合法性和可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_eed50226ea34_59 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、合法性和可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_eed50226ea34_59 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_59 e c = .supported ↔ supported check_eed50226ea34_59 e c :=
  supported_iff check_eed50226ea34_59 e c
example : tests check_eed50226ea34_59 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十四条（节选）　法规案的起草、调研、论证、表决前评估和立法后评估，可以根据实际需要，委托高等院校、科研机构、社会组织等进行，
可选委托、授权及邀请
-/
def check_eed50226ea34_84 : Rule := ⟨"法规案的起草、调研、论证、表决前评估和立法后评估，", none, some "根据实际需要", .entrust, "委托", "高等院校、科研机构、社会组织等进行"⟩
theorem rule_eed50226ea34_84 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_84 e c = .supported ↔ supported check_eed50226ea34_84 e c :=
  supported_iff check_eed50226ea34_84 e c
example : tests check_eed50226ea34_84 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第十条（节选）　市、区、街道总工会、共青团、妇女联合会，以及行业协会可以设立人民调解委员会，
可选组织及规划
-/
def check_121760d8b423_10 : Rule := ⟨"市、区、街道总工会、共青团、妇女联合会，以及行业协会", none, none, .organization, "设立", "人民调解委员会"⟩
theorem rule_121760d8b423_10 (e : Evidence) (c : Claim) :
    review check_121760d8b423_10 e c = .supported ↔ supported check_121760d8b423_10 e c :=
  supported_iff check_121760d8b423_10 e c
example : tests check_121760d8b423_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第六条（节选）　同一行业或者性质相近的行业，根据需要可以建立产业工会或者工会联合会。
可选组织及规划
-/
def check_9e380eab44db_6 : Rule := ⟨"同一行业或者性质相近的行业，根据需要", some "根据需要", none, .organization, "建立", "产业工会或者工会联合会"⟩
theorem rule_9e380eab44db_6 (e : Evidence) (c : Claim) :
    review check_9e380eab44db_6 e c = .supported ↔ supported check_9e380eab44db_6 e c :=
  supported_iff check_9e380eab44db_6 e c
example : tests check_9e380eab44db_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第十一条（节选）　执法检查项目需要调整的，有关专门委员会或者工作机构可以提出建议，
可选申请及提议
-/
def check_8fc50242d53c_11 : Rule := ⟨"执法检查项目需要调整的，有关专门委员会或者工作机构", none, none, .request, "提出", "建议"⟩
theorem rule_8fc50242d53c_11 (e : Evidence) (c : Claim) :
    review check_8fc50242d53c_11 e c = .supported ↔ supported check_8fc50242d53c_11 e c :=
  supported_iff check_8fc50242d53c_11 e c
example : tests check_8fc50242d53c_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第十二条（节选）　执法检查组可以邀请上级、下级人民代表大会代表以及有关专家、市民代表参加执法检查活动。
可选委托、授权及邀请
-/
def check_8fc50242d53c_12 : Rule := ⟨"执法检查组", none, none, .entrust, "邀请", "上级、下级人民代表大会代表以及有关专家、市民代表参加执法检查活动"⟩
theorem rule_8fc50242d53c_12 (e : Evidence) (c : Claim) :
    review check_8fc50242d53c_12 e c = .supported ↔ supported check_8fc50242d53c_12 e c :=
  supported_iff check_8fc50242d53c_12 e c
example : tests check_8fc50242d53c_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第十九条（节选）　执法检查组可以通过实地考察、调查、座谈、检查、听证、民意测验、抽样调查、评估以及查阅有关档案、案卷等多种方式了解法律、法规实施情况。
可选办理方式
-/
def check_8fc50242d53c_19 : Rule := ⟨"执法检查组", none, none, .method, "通过", "实地考察、调查、座谈、检查、听证、民意测验、抽样调查、评估以及查阅有关档案、案卷等多种方式了解法律、法规实施情况"⟩
theorem rule_8fc50242d53c_19 (e : Evidence) (c : Claim) :
    review check_8fc50242d53c_19 e c = .supported ↔ supported check_8fc50242d53c_19 e c :=
  supported_iff check_8fc50242d53c_19 e c
example : tests check_8fc50242d53c_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
