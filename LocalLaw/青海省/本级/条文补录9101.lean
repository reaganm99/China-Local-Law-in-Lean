import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第四十条（节选）　省人民政府可以根据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_4ca40e61779d_40 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施办法"⟩
theorem rule_4ca40e61779d_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_4ca40e61779d_40 s allSeen xs = positive check_4ca40e61779d_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4ca40e61779d_40 x) ∧
    (review check_4ca40e61779d_40 s allSeen xs = negative check_4ca40e61779d_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4ca40e61779d_40 xs = .no) :=
  ⟨positive_iff check_4ca40e61779d_40 s allSeen xs, negative_iff check_4ca40e61779d_40 s allSeen xs⟩
example : tests check_4ca40e61779d_40 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三条（节选）　乡、民族乡、镇人民代表大会应当坚持党的领导，坚持民主集中制，依法行使职权。
义务履行逐份记录核对
-/
def check_9b97a36c3f65_3 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", .duty, "坚持党的领导，坚持民主集中制，依法行使职权"⟩
theorem rule_9b97a36c3f65_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_9b97a36c3f65_3 s allSeen xs = positive check_9b97a36c3f65_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9b97a36c3f65_3 x) ∧
    (review check_9b97a36c3f65_3 s allSeen xs = negative check_9b97a36c3f65_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9b97a36c3f65_3 xs = .no) :=
  ⟨positive_iff check_9b97a36c3f65_3 s allSeen xs, negative_iff check_9b97a36c3f65_3 s allSeen xs⟩
example : tests check_9b97a36c3f65_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第六十九条（节选）　上级人民政府应当对下级人民政府实施乡村振兴战略的目标完成情况等进行考核，考核结果作为人民政府及其负责人综合考核评价的重要内容。
义务履行逐份记录核对
-/
def check_442e73224606_69 : Rule :=
  ⟨"上级人民政府", .duty, "对下级人民政府实施乡村振兴战略的目标完成情况等进行考核，考核结果作为人民政府及其负责人综合考核评价的重要内容"⟩
theorem rule_442e73224606_69 (s allSeen : Fact) (xs : List Entry) :
    (review check_442e73224606_69 s allSeen xs = positive check_442e73224606_69.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_442e73224606_69 x) ∧
    (review check_442e73224606_69 s allSeen xs = negative check_442e73224606_69.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_442e73224606_69 xs = .no) :=
  ⟨positive_iff check_442e73224606_69 s allSeen xs, negative_iff check_442e73224606_69 s allSeen xs⟩
example : tests check_442e73224606_69 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第十条（节选）　省人大常委会应受理省人大代表对省人民政府、省高级人民法院、省人民检察院及其国家工作人员的申诉、控告和检举。
义务履行逐份记录核对
-/
def check_aab7dead4818_10 : Rule :=
  ⟨"省人大常委会", .duty, "受理省人大代表对省人民政府、省高级人民法院、省人民检察院及其国家工作人员的申诉、控告和检举"⟩
theorem rule_aab7dead4818_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_aab7dead4818_10 s allSeen xs = positive check_aab7dead4818_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_aab7dead4818_10 x) ∧
    (review check_aab7dead4818_10 s allSeen xs = negative check_aab7dead4818_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_aab7dead4818_10 xs = .no) :=
  ⟨positive_iff check_aab7dead4818_10 s allSeen xs, negative_iff check_aab7dead4818_10 s allSeen xs⟩
example : tests check_aab7dead4818_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第五十条（节选）　常务委员会组成人员应当按表决器。
义务履行逐份记录核对
-/
def check_e2000a668a9f_50 : Rule :=
  ⟨"常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_e2000a668a9f_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2000a668a9f_50 s allSeen xs = positive check_e2000a668a9f_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2000a668a9f_50 x) ∧
    (review check_e2000a668a9f_50 s allSeen xs = negative check_e2000a668a9f_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2000a668a9f_50 xs = .no) :=
  ⟨positive_iff check_e2000a668a9f_50 s allSeen xs, negative_iff check_e2000a668a9f_50 s allSeen xs⟩
example : tests check_e2000a668a9f_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三十六条（节选）　高等院校、研究开发机构应当规定或者与科技人员约定兼职或者离岗从事科技成果转化活动期间和期满后的权利义务。
义务履行逐份记录核对
-/
def check_ea0b539ec18d_36 : Rule :=
  ⟨"高等院校、研究开发机构", .duty, "规定或者与科技人员约定兼职或者离岗从事科技成果转化活动期间和期满后的权利义务"⟩
theorem rule_ea0b539ec18d_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_ea0b539ec18d_36 s allSeen xs = positive check_ea0b539ec18d_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ea0b539ec18d_36 x) ∧
    (review check_ea0b539ec18d_36 s allSeen xs = negative check_ea0b539ec18d_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ea0b539ec18d_36 xs = .no) :=
  ⟨positive_iff check_ea0b539ec18d_36 s allSeen xs, negative_iff check_ea0b539ec18d_36 s allSeen xs⟩
example : tests check_ea0b539ec18d_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第十六条（节选）　常务委员会、专门委员会，应当对本级人民代表大会或者常务委员会通过的代表议案的决议或者决定执行情况进行监督检查。
义务履行逐份记录核对
-/
def check_19b73bc83fbb_16 : Rule :=
  ⟨"常务委员会、专门委员会", .duty, "对本级人民代表大会或者常务委员会通过的代表议案的决议或者决定执行情况进行监督检查"⟩
theorem rule_19b73bc83fbb_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_19b73bc83fbb_16 s allSeen xs = positive check_19b73bc83fbb_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_19b73bc83fbb_16 x) ∧
    (review check_19b73bc83fbb_16 s allSeen xs = negative check_19b73bc83fbb_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_19b73bc83fbb_16 xs = .no) :=
  ⟨positive_iff check_19b73bc83fbb_16 s allSeen xs, negative_iff check_19b73bc83fbb_16 s allSeen xs⟩
example : tests check_19b73bc83fbb_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第二十三条（节选）　承办单位应在收到代表建议之日起３个月内办理完毕。
义务履行逐份记录核对
-/
def check_19b73bc83fbb_23 : Rule :=
  ⟨"承办单位", .duty, "在收到代表建议之日起３个月内办理完毕"⟩
theorem rule_19b73bc83fbb_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_19b73bc83fbb_23 s allSeen xs = positive check_19b73bc83fbb_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_19b73bc83fbb_23 x) ∧
    (review check_19b73bc83fbb_23 s allSeen xs = negative check_19b73bc83fbb_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_19b73bc83fbb_23 xs = .no) :=
  ⟨positive_iff check_19b73bc83fbb_23 s allSeen xs, negative_iff check_19b73bc83fbb_23 s allSeen xs⟩
example : tests check_19b73bc83fbb_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第四条（节选）　本省地方各级人民代表大会代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_934efe060df5_4 : Rule :=
  ⟨"本省地方各级人民代表大会代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_934efe060df5_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_934efe060df5_4 s allSeen xs = positive check_934efe060df5_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_934efe060df5_4 x) ∧
    (review check_934efe060df5_4 s allSeen xs = negative check_934efe060df5_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_934efe060df5_4 xs = .no) :=
  ⟨positive_iff check_934efe060df5_4 s allSeen xs, negative_iff check_934efe060df5_4 s allSeen xs⟩
example : tests check_934efe060df5_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第三十五条（节选）　各政党、各人民团体，可以联合或者单独推荐代表候选人。
可选行为逐份记录核对
-/
def check_3f133be2ef77_35 : Rule :=
  ⟨"各政党、各人民团体", .permission, "联合或者单独推荐代表候选人"⟩
theorem rule_3f133be2ef77_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_3f133be2ef77_35 s allSeen xs = positive check_3f133be2ef77_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3f133be2ef77_35 x) ∧
    (review check_3f133be2ef77_35 s allSeen xs = negative check_3f133be2ef77_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3f133be2ef77_35 xs = .no) :=
  ⟨positive_iff check_3f133be2ef77_35 s allSeen xs, negative_iff check_3f133be2ef77_35 s allSeen xs⟩
example : tests check_3f133be2ef77_35 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第六条（节选）　工会、共产主义青年团、残疾人联合会等社会团体，应当在各自的工作范围内，做好维护妇女权益的工作。
义务履行逐份记录核对
-/
def check_dfad5a081c20_6 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会等社会团体", .duty, "在各自的工作范围内，做好维护妇女权益的工作"⟩
theorem rule_dfad5a081c20_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_dfad5a081c20_6 s allSeen xs = positive check_dfad5a081c20_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dfad5a081c20_6 x) ∧
    (review check_dfad5a081c20_6 s allSeen xs = negative check_dfad5a081c20_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dfad5a081c20_6 xs = .no) :=
  ⟨positive_iff check_dfad5a081c20_6 s allSeen xs, negative_iff check_dfad5a081c20_6 s allSeen xs⟩
example : tests check_dfad5a081c20_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第八条（节选）　有关部门应当采取措施，逐步提高妇女代表的比例。
义务履行逐份记录核对
-/
def check_dfad5a081c20_8 : Rule :=
  ⟨"有关部门", .duty, "采取措施，逐步提高妇女代表的比例"⟩
theorem rule_dfad5a081c20_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_dfad5a081c20_8 s allSeen xs = positive check_dfad5a081c20_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dfad5a081c20_8 x) ∧
    (review check_dfad5a081c20_8 s allSeen xs = negative check_dfad5a081c20_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dfad5a081c20_8 xs = .no) :=
  ⟨positive_iff check_dfad5a081c20_8 s allSeen xs, negative_iff check_dfad5a081c20_8 s allSeen xs⟩
example : tests check_dfad5a081c20_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十四条（节选）　各州、县人民政府可以在野生动物相对集中的地区建立保护区和禁猎区，并报省野生动物行政主管部门备案。
可选行为逐份记录核对
-/
def check_af9bf155eacf_14 : Rule :=
  ⟨"各州、县人民政府", .permission, "在野生动物相对集中的地区建立保护区和禁猎区，并报省野生动物行政主管部门备案"⟩
theorem rule_af9bf155eacf_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_af9bf155eacf_14 s allSeen xs = positive check_af9bf155eacf_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_af9bf155eacf_14 x) ∧
    (review check_af9bf155eacf_14 s allSeen xs = negative check_af9bf155eacf_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_af9bf155eacf_14 xs = .no) :=
  ⟨positive_iff check_af9bf155eacf_14 s allSeen xs, negative_iff check_af9bf155eacf_14 s allSeen xs⟩
example : tests check_af9bf155eacf_14 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第四条（节选）　国家工作人员应当带头树立良好家风，履行家庭教育责任。
义务履行逐份记录核对
-/
def check_640598eb8fb8_4 : Rule :=
  ⟨"国家工作人员", .duty, "带头树立良好家风，履行家庭教育责任"⟩
theorem rule_640598eb8fb8_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_640598eb8fb8_4 s allSeen xs = positive check_640598eb8fb8_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_640598eb8fb8_4 x) ∧
    (review check_640598eb8fb8_4 s allSeen xs = negative check_640598eb8fb8_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_640598eb8fb8_4 xs = .no) :=
  ⟨positive_iff check_640598eb8fb8_4 s allSeen xs, negative_iff check_640598eb8fb8_4 s allSeen xs⟩
example : tests check_640598eb8fb8_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十九条（节选）　婴幼儿照护服务机构、早期教育服务机构应当为未成年人的父母或者其他监护人提供科学养育指导等家庭教育指导服务。
义务履行逐份记录核对
-/
def check_640598eb8fb8_39 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构", .duty, "为未成年人的父母或者其他监护人提供科学养育指导等家庭教育指导服务"⟩
theorem rule_640598eb8fb8_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_640598eb8fb8_39 s allSeen xs = positive check_640598eb8fb8_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_640598eb8fb8_39 x) ∧
    (review check_640598eb8fb8_39 s allSeen xs = negative check_640598eb8fb8_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_640598eb8fb8_39 xs = .no) :=
  ⟨positive_iff check_640598eb8fb8_39 s allSeen xs, negative_iff check_640598eb8fb8_39 s allSeen xs⟩
example : tests check_640598eb8fb8_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第四十三条（节选）　儿童福利机构、未成年人救助保护机构应当对本机构安排的寄养家庭、接受救助保护的未成年人的父母或者其他监护人提供家庭教育指导。
义务履行逐份记录核对
-/
def check_640598eb8fb8_43 : Rule :=
  ⟨"儿童福利机构、未成年人救助保护机构", .duty, "对本机构安排的寄养家庭、接受救助保护的未成年人的父母或者其他监护人提供家庭教育指导"⟩
theorem rule_640598eb8fb8_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_640598eb8fb8_43 s allSeen xs = positive check_640598eb8fb8_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_640598eb8fb8_43 x) ∧
    (review check_640598eb8fb8_43 s allSeen xs = negative check_640598eb8fb8_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_640598eb8fb8_43 xs = .no) :=
  ⟨positive_iff check_640598eb8fb8_43 s allSeen xs, negative_iff check_640598eb8fb8_43 s allSeen xs⟩
example : tests check_640598eb8fb8_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第二十条（节选）　省内师范院校应当有计划地开设特殊教育课程或者讲授有关内容，培养、培训特殊教育师资。
义务履行逐份记录核对
-/
def check_73df013f4bfe_20 : Rule :=
  ⟨"省内师范院校", .duty, "有计划地开设特殊教育课程或者讲授有关内容，培养、培训特殊教育师资"⟩
theorem rule_73df013f4bfe_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_73df013f4bfe_20 s allSeen xs = positive check_73df013f4bfe_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_73df013f4bfe_20 x) ∧
    (review check_73df013f4bfe_20 s allSeen xs = negative check_73df013f4bfe_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_73df013f4bfe_20 xs = .no) :=
  ⟨positive_iff check_73df013f4bfe_20 s allSeen xs, negative_iff check_73df013f4bfe_20 s allSeen xs⟩
example : tests check_73df013f4bfe_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第十一条（节选）　国家机关、企事业单位应当结合各自工作，组织开展多种形式的社会科学普及活动。
义务履行逐份记录核对
-/
def check_5d4de8d3b67a_11 : Rule :=
  ⟨"国家机关、企事业单位", .duty, "结合各自工作，组织开展多种形式的社会科学普及活动"⟩
theorem rule_5d4de8d3b67a_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_5d4de8d3b67a_11 s allSeen xs = positive check_5d4de8d3b67a_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5d4de8d3b67a_11 x) ∧
    (review check_5d4de8d3b67a_11 s allSeen xs = negative check_5d4de8d3b67a_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5d4de8d3b67a_11 xs = .no) :=
  ⟨positive_iff check_5d4de8d3b67a_11 s allSeen xs, negative_iff check_5d4de8d3b67a_11 s allSeen xs⟩
example : tests check_5d4de8d3b67a_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第十二条（节选）　科技人员应当深入农村牧区，开展科技服务，帮助农牧民掌握先进实用的生产技术和方法；
义务履行逐份记录核对
-/
def check_1c0ae4883950_12 : Rule :=
  ⟨"科技人员", .duty, "深入农村牧区，开展科技服务，帮助农牧民掌握先进实用的生产技术和方法"⟩
theorem rule_1c0ae4883950_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c0ae4883950_12 s allSeen xs = positive check_1c0ae4883950_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c0ae4883950_12 x) ∧
    (review check_1c0ae4883950_12 s allSeen xs = negative check_1c0ae4883950_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c0ae4883950_12 xs = .no) :=
  ⟨positive_iff check_1c0ae4883950_12 s allSeen xs, negative_iff check_1c0ae4883950_12 s allSeen xs⟩
example : tests check_1c0ae4883950_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第十九条（节选）　工会、共青团、妇联等社会团体应当以提高职工、青少年和妇女的科学文化素质和技术素质为重点，组织开展多种形式的科普宣传活动和职业技能培训。
义务履行逐份记录核对
-/
def check_1c0ae4883950_19 : Rule :=
  ⟨"工会、共青团、妇联等社会团体", .duty, "以提高职工、青少年和妇女的科学文化素质和技术素质为重点，组织开展多种形式的科普宣传活动和职业技能培训"⟩
theorem rule_1c0ae4883950_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c0ae4883950_19 s allSeen xs = positive check_1c0ae4883950_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c0ae4883950_19 x) ∧
    (review check_1c0ae4883950_19 s allSeen xs = negative check_1c0ae4883950_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c0ae4883950_19 xs = .no) :=
  ⟨positive_iff check_1c0ae4883950_19 s allSeen xs, negative_iff check_1c0ae4883950_19 s allSeen xs⟩
example : tests check_1c0ae4883950_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第七条（节选）　各级人民政府及广播、电视、报刊等新闻单位，应当大力宣传国土绿化的重要意义，提高全社会履行绿化义务、保护和建设生态环境的自觉性。
义务履行逐份记录核对
-/
def check_485e4db4bdc5_7 : Rule :=
  ⟨"各级人民政府及广播、电视、报刊等新闻单位", .duty, "大力宣传国土绿化的重要意义，提高全社会履行绿化义务、保护和建设生态环境的自觉性"⟩
theorem rule_485e4db4bdc5_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_485e4db4bdc5_7 s allSeen xs = positive check_485e4db4bdc5_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_485e4db4bdc5_7 x) ∧
    (review check_485e4db4bdc5_7 s allSeen xs = negative check_485e4db4bdc5_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_485e4db4bdc5_7 xs = .no) :=
  ⟨positive_iff check_485e4db4bdc5_7 s allSeen xs, negative_iff check_485e4db4bdc5_7 s allSeen xs⟩
example : tests check_485e4db4bdc5_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二十九条（节选）　有关单位应当限期补植苗木，恢复植被。
义务履行逐份记录核对
-/
def check_485e4db4bdc5_29 : Rule :=
  ⟨"有关单位", .duty, "限期补植苗木，恢复植被"⟩
theorem rule_485e4db4bdc5_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_485e4db4bdc5_29 s allSeen xs = positive check_485e4db4bdc5_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_485e4db4bdc5_29 x) ∧
    (review check_485e4db4bdc5_29 s allSeen xs = negative check_485e4db4bdc5_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_485e4db4bdc5_29 xs = .no) :=
  ⟨positive_iff check_485e4db4bdc5_29 s allSeen xs, negative_iff check_485e4db4bdc5_29 s allSeen xs⟩
example : tests check_485e4db4bdc5_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第十九条（节选）　市（州）、县级人民政府可以从本级代表性项目名录中选择具有历史、文学、艺术、科学价值的代表性项目，向上一级人民政府文化和旅游主管部门推荐列入上一级代表性项目名录。
可选行为逐份记录核对
-/
def check_5c83bb455641_19 : Rule :=
  ⟨"市（州）、县级人民政府", .permission, "从本级代表性项目名录中选择具有历史、文学、艺术、科学价值的代表性项目，向上一级人民政府文化和旅游主管部门推荐列入上一级代表性项目名录"⟩
theorem rule_5c83bb455641_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_5c83bb455641_19 s allSeen xs = positive check_5c83bb455641_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5c83bb455641_19 x) ∧
    (review check_5c83bb455641_19 s allSeen xs = negative check_5c83bb455641_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5c83bb455641_19 xs = .no) :=
  ⟨positive_iff check_5c83bb455641_19 s allSeen xs, negative_iff check_5c83bb455641_19 s allSeen xs⟩
example : tests check_5c83bb455641_19 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第三十五条（节选）　本级人民政府应当在每年六月至九月期间，将上一年度本级决算草案及其报告提请本级人民代表大会常务委员会审查和批准。
义务履行逐份记录核对
-/
def check_0da8de37db15_35 : Rule :=
  ⟨"本级人民政府", .duty, "在每年六月至九月期间，将上一年度本级决算草案及其报告提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_0da8de37db15_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_0da8de37db15_35 s allSeen xs = positive check_0da8de37db15_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0da8de37db15_35 x) ∧
    (review check_0da8de37db15_35 s allSeen xs = negative check_0da8de37db15_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0da8de37db15_35 xs = .no) :=
  ⟨positive_iff check_0da8de37db15_35 s allSeen xs, negative_iff check_0da8de37db15_35 s allSeen xs⟩
example : tests check_0da8de37db15_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第二十二条（节选）　各部门、各单位应当对预算执行情况以及政策、项目实施效果开展绩效评价。
义务履行逐份记录核对
-/
def check_90d2ae39de53_22 : Rule :=
  ⟨"各部门、各单位", .duty, "对预算执行情况以及政策、项目实施效果开展绩效评价"⟩
theorem rule_90d2ae39de53_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_90d2ae39de53_22 s allSeen xs = positive check_90d2ae39de53_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_90d2ae39de53_22 x) ∧
    (review check_90d2ae39de53_22 s allSeen xs = negative check_90d2ae39de53_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_90d2ae39de53_22 xs = .no) :=
  ⟨positive_iff check_90d2ae39de53_22 s allSeen xs, negative_iff check_90d2ae39de53_22 s allSeen xs⟩
example : tests check_90d2ae39de53_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
