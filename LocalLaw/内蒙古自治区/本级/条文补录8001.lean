import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第五十五条（节选）　违反本条例规定的行为，国家有关法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_ee63266b09b3_55 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_ee63266b09b3_55 (e : Evidence) :
    review check_ee63266b09b3_55 e = branch check_ee63266b09b3_55 ↔ matched check_ee63266b09b3_55 e :=
  branch_iff check_ee63266b09b3_55 e
example : tests check_ee63266b09b3_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第六十七条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出规定的，从其规定。
另有规定援引核对
-/
def check_1ae0a7d47f2d_67 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_1ae0a7d47f2d_67 (e : Evidence) :
    review check_1ae0a7d47f2d_67 e = branch check_1ae0a7d47f2d_67 ↔ matched check_1ae0a7d47f2d_67 e :=
  branch_iff check_1ae0a7d47f2d_67 e
example : tests check_1ae0a7d47f2d_67 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第十七条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_89fee36667d9_17 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_89fee36667d9_17 (e : Evidence) :
    review check_89fee36667d9_17 e = branch check_89fee36667d9_17 ↔ matched check_89fee36667d9_17 e :=
  branch_iff check_89fee36667d9_17 e
example : tests check_89fee36667d9_17 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第三十二条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_a4a016223cd9_32 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a4a016223cd9_32 (e : Evidence) :
    review check_a4a016223cd9_32 e = branch check_a4a016223cd9_32 ↔ matched check_a4a016223cd9_32 e :=
  branch_iff check_a4a016223cd9_32 e
example : tests check_a4a016223cd9_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第六十六条（节选）　对违反本条例规定的行为，国家有关法律、法规已经作出处罚规定的，从其规定。
另有规定援引核对
-/
def check_097263a8fa0a_66 : Rule :=
  ⟨"对违反本条例规定的行为，", "国家有关法律、法规已经作出处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_097263a8fa0a_66 (e : Evidence) :
    review check_097263a8fa0a_66 e = branch check_097263a8fa0a_66 ↔ matched check_097263a8fa0a_66 e :=
  branch_iff check_097263a8fa0a_66 e
example : tests check_097263a8fa0a_66 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第七十一条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_03e33d7493e5_71 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_03e33d7493e5_71 (e : Evidence) :
    review check_03e33d7493e5_71 e = branch check_03e33d7493e5_71 ↔ matched check_03e33d7493e5_71 e :=
  branch_iff check_03e33d7493e5_71 e
example : tests check_03e33d7493e5_71 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第六十四条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_930d1af38599_64 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_930d1af38599_64 (e : Evidence) :
    review check_930d1af38599_64 e = branch check_930d1af38599_64 ↔ matched check_930d1af38599_64 e :=
  branch_iff check_930d1af38599_64 e
example : tests check_930d1af38599_64 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第四十条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_d3c87271b1e8_40 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_d3c87271b1e8_40 (e : Evidence) :
    review check_d3c87271b1e8_40 e = branch check_d3c87271b1e8_40 ↔ matched check_d3c87271b1e8_40 e :=
  branch_iff check_d3c87271b1e8_40 e
example : tests check_d3c87271b1e8_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第四十一条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_44d81e1be872_41 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_44d81e1be872_41 (e : Evidence) :
    review check_44d81e1be872_41 e = branch check_44d81e1be872_41 ↔ matched check_44d81e1be872_41 e :=
  branch_iff check_44d81e1be872_41 e
example : tests check_44d81e1be872_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第二十七条（节选）　对违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_72f411ea4910_27 : Rule :=
  ⟨"对违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_72f411ea4910_27 (e : Evidence) :
    review check_72f411ea4910_27 e = branch check_72f411ea4910_27 ↔ matched check_72f411ea4910_27 e :=
  branch_iff check_72f411ea4910_27 e
example : tests check_72f411ea4910_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第三十一条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出处罚规定的，从其规定。
另有规定援引核对
-/
def check_39abc3102604_31 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_39abc3102604_31 (e : Evidence) :
    review check_39abc3102604_31 e = branch check_39abc3102604_31 ↔ matched check_39abc3102604_31 e :=
  branch_iff check_39abc3102604_31 e
example : tests check_39abc3102604_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第二十八条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_84d842b52e57_28 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_84d842b52e57_28 (e : Evidence) :
    review check_84d842b52e57_28 e = branch check_84d842b52e57_28 ↔ matched check_84d842b52e57_28 e :=
  branch_iff check_84d842b52e57_28 e
example : tests check_84d842b52e57_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第三十二条（节选）　记录可以采取笔记、录音、录像、拍照等方式，但是法律、法规另有规定的除外。
另有规定例外核对
-/
def check_0db48b5bed72_32 : Rule :=
  ⟨"记录可以采取笔记、录音、录像、拍照等方式，但是", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0db48b5bed72_32 (e : Evidence) :
    review check_0db48b5bed72_32 e = branch check_0db48b5bed72_32 ↔ matched check_0db48b5bed72_32 e :=
  branch_iff check_0db48b5bed72_32 e
example : tests check_0db48b5bed72_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第五十一条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_0db48b5bed72_51 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_0db48b5bed72_51 (e : Evidence) :
    review check_0db48b5bed72_51 e = branch check_0db48b5bed72_51 ↔ matched check_0db48b5bed72_51 e :=
  branch_iff check_0db48b5bed72_51 e
example : tests check_0db48b5bed72_51 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
原文节选
第十五条（节选）　违反本条例的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_1c798feebd99_15 : Rule :=
  ⟨"违反本条例的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_1c798feebd99_15 (e : Evidence) :
    review check_1c798feebd99_15 e = branch check_1c798feebd99_15 ↔ matched check_1c798feebd99_15 e :=
  branch_iff check_1c798feebd99_15 e
example : tests check_1c798feebd99_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第四十二条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_a9879d8c88d0_42 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a9879d8c88d0_42 (e : Evidence) :
    review check_a9879d8c88d0_42 e = branch check_a9879d8c88d0_42 ↔ matched check_a9879d8c88d0_42 e :=
  branch_iff check_a9879d8c88d0_42 e
example : tests check_a9879d8c88d0_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第五十条（节选）　违反本条例规定，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_bf8296c44935_50 : Rule :=
  ⟨"违反本条例规定，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_bf8296c44935_50 (e : Evidence) :
    review check_bf8296c44935_50 e = branch check_bf8296c44935_50 ↔ matched check_bf8296c44935_50 e :=
  branch_iff check_bf8296c44935_50 e
example : tests check_bf8296c44935_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第六十条（节选）　违反本办法规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_fdeaff023468_60 : Rule :=
  ⟨"违反本办法规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_fdeaff023468_60 (e : Evidence) :
    review check_fdeaff023468_60 e = branch check_fdeaff023468_60 ↔ matched check_fdeaff023468_60 e :=
  branch_iff check_fdeaff023468_60 e
example : tests check_fdeaff023468_60 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第十一条（节选）　法律另有规定的除外。
另有规定例外核对
-/
def check_8b478eeaee30_11 : Rule :=
  ⟨"", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_8b478eeaee30_11 (e : Evidence) :
    review check_8b478eeaee30_11 e = branch check_8b478eeaee30_11 ↔ matched check_8b478eeaee30_11 e :=
  branch_iff check_8b478eeaee30_11 e
example : tests check_8b478eeaee30_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十二条（节选）　国家法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_6e04ed47fe64_12 : Rule :=
  ⟨"", "国家法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_6e04ed47fe64_12 (e : Evidence) :
    review check_6e04ed47fe64_12 e = branch check_6e04ed47fe64_12 ↔ matched check_6e04ed47fe64_12 e :=
  branch_iff check_6e04ed47fe64_12 e
example : tests check_6e04ed47fe64_12 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第三十七条（节选）　除国家另有规定外，用人单位不得以性别、婚育状况等为由，拒绝录（聘）用妇女或者差别化地提高对妇女的录（聘）用标准。
另有规定例外核对
-/
def check_f4b089e6a679_37 : Rule :=
  ⟨"除", "国家另有规定", "外，用人单位不得以性别、婚育状况等为由，拒绝录（聘）用妇女或者差别化地提高对妇女的录（聘）用标准", .state, [], false⟩
theorem rule_f4b089e6a679_37 (e : Evidence) :
    review check_f4b089e6a679_37 e = branch check_f4b089e6a679_37 ↔ matched check_f4b089e6a679_37 e :=
  branch_iff check_f4b089e6a679_37 e
example : tests check_f4b089e6a679_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第四十九条（节选）　法律对讨论决定嘎查村集体经济组织财产和成员权益的事项另有规定的，依照其规定。
另有规定援引核对
-/
def check_701d4899eb57_49 : Rule :=
  ⟨"", "法律对讨论决定嘎查村集体经济组织财产和成员权益的事项另有规定", "的，依照其规定", .law, [], true⟩
theorem rule_701d4899eb57_49 (e : Evidence) :
    review check_701d4899eb57_49 e = branch check_701d4899eb57_49 ↔ matched check_701d4899eb57_49 e :=
  branch_iff check_701d4899eb57_49 e
example : tests check_701d4899eb57_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第十九条（节选）　除法律、法规另有规定外，经营者未经消费者本人同意，不得以任何理由将消费者的个人信息向第三人披露。
另有规定例外核对
-/
def check_ea70e8b522a3_19 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，经营者未经消费者本人同意，不得以任何理由将消费者的个人信息向第三人披露", .law, [.regulation], false⟩
theorem rule_ea70e8b522a3_19 (e : Evidence) :
    review check_ea70e8b522a3_19 e = branch check_ea70e8b522a3_19 ↔ matched check_ea70e8b522a3_19 e :=
  branch_iff check_ea70e8b522a3_19 e
example : tests check_ea70e8b522a3_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第八十四条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_2f8fc2b24433_84 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_2f8fc2b24433_84 (e : Evidence) :
    review check_2f8fc2b24433_84 e = branch check_2f8fc2b24433_84 ↔ matched check_2f8fc2b24433_84 e :=
  branch_iff check_2f8fc2b24433_84 e
example : tests check_2f8fc2b24433_84 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第七十七条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_27724aaca072_77 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_27724aaca072_77 (e : Evidence) :
    review check_27724aaca072_77 e = branch check_27724aaca072_77 ↔ matched check_27724aaca072_77 e :=
  branch_iff check_27724aaca072_77 e
example : tests check_27724aaca072_77 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第七十七条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_ef5c8663406c_77 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_ef5c8663406c_77 (e : Evidence) :
    review check_ef5c8663406c_77 e = branch check_ef5c8663406c_77 ↔ matched check_ef5c8663406c_77 e :=
  branch_iff check_ef5c8663406c_77 e
example : tests check_ef5c8663406c_77 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第九十七条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_32c322bcd58d_97 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_32c322bcd58d_97 (e : Evidence) :
    review check_32c322bcd58d_97 e = branch check_32c322bcd58d_97 ↔ matched check_32c322bcd58d_97 e :=
  branch_iff check_32c322bcd58d_97 e
example : tests check_32c322bcd58d_97 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第五十三条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_14c79919037a_53 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_14c79919037a_53 (e : Evidence) :
    review check_14c79919037a_53 e = branch check_14c79919037a_53 ↔ matched check_14c79919037a_53 e :=
  branch_iff check_14c79919037a_53 e
example : tests check_14c79919037a_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第一百零六条（节选）　对违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_b3f9693070ff_106 : Rule :=
  ⟨"对违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_b3f9693070ff_106 (e : Evidence) :
    review check_b3f9693070ff_106 e = branch check_b3f9693070ff_106 ↔ matched check_b3f9693070ff_106 e :=
  branch_iff check_b3f9693070ff_106 e
example : tests check_b3f9693070ff_106 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第七十四条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_dcd531c30732_74 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_dcd531c30732_74 (e : Evidence) :
    review check_dcd531c30732_74 e = branch check_dcd531c30732_74 ↔ matched check_dcd531c30732_74 e :=
  branch_iff check_dcd531c30732_74 e
example : tests check_dcd531c30732_74 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第四十一条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_aee5d3896f66_41 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_aee5d3896f66_41 (e : Evidence) :
    review check_aee5d3896f66_41 e = branch check_aee5d3896f66_41 ↔ matched check_aee5d3896f66_41 e :=
  branch_iff check_aee5d3896f66_41 e
example : tests check_aee5d3896f66_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第四十四条（节选）　国家法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_0905180b55ea_44 : Rule :=
  ⟨"", "国家法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_0905180b55ea_44 (e : Evidence) :
    review check_0905180b55ea_44 e = branch check_0905180b55ea_44 ↔ matched check_0905180b55ea_44 e :=
  branch_iff check_0905180b55ea_44 e
example : tests check_0905180b55ea_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第四十五条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_0905180b55ea_45 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_0905180b55ea_45 (e : Evidence) :
    review check_0905180b55ea_45 e = branch check_0905180b55ea_45 ↔ matched check_0905180b55ea_45 e :=
  branch_iff check_0905180b55ea_45 e
example : tests check_0905180b55ea_45 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第十七条（节选）　气象主管机构会同其他有关部门向社会联合发布气象衍生、次生灾害的预报、警报和预警信号，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_4fe28eddcb00_17 : Rule :=
  ⟨"气象主管机构会同其他有关部门向社会联合发布气象衍生、次生灾害的预报、警报和预警信号，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_4fe28eddcb00_17 (e : Evidence) :
    review check_4fe28eddcb00_17 e = branch check_4fe28eddcb00_17 ↔ matched check_4fe28eddcb00_17 e :=
  branch_iff check_4fe28eddcb00_17 e
example : tests check_4fe28eddcb00_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第四十七条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_ef5ac17367ca_47 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_ef5ac17367ca_47 (e : Evidence) :
    review check_ef5ac17367ca_47 e = branch check_ef5ac17367ca_47 ↔ matched check_ef5ac17367ca_47 e :=
  branch_iff check_ef5ac17367ca_47 e
example : tests check_ef5ac17367ca_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第三十六条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_4cac192cc90b_36 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_4cac192cc90b_36 (e : Evidence) :
    review check_4cac192cc90b_36 e = branch check_4cac192cc90b_36 ↔ matched check_4cac192cc90b_36 e :=
  branch_iff check_4cac192cc90b_36 e
example : tests check_4cac192cc90b_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第五十九条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_e2f459ca545e_59 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_e2f459ca545e_59 (e : Evidence) :
    review check_e2f459ca545e_59 e = branch check_e2f459ca545e_59 ↔ matched check_e2f459ca545e_59 e :=
  branch_iff check_e2f459ca545e_59 e
example : tests check_e2f459ca545e_59 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第四十四条（节选）　除法律另有规定外，矿区生态修复费用不得被查封、冻结或者划拨。
另有规定例外核对
-/
def check_4b2c6d067d90_44 : Rule :=
  ⟨"除", "法律另有规定", "外，矿区生态修复费用不得被查封、冻结或者划拨", .law, [], false⟩
theorem rule_4b2c6d067d90_44 (e : Evidence) :
    review check_4b2c6d067d90_44 e = branch check_4b2c6d067d90_44 ↔ matched check_4b2c6d067d90_44 e :=
  branch_iff check_4b2c6d067d90_44 e
example : tests check_4b2c6d067d90_44 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第十八条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_a74ae414596f_18 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_a74ae414596f_18 (e : Evidence) :
    review check_a74ae414596f_18 e = branch check_a74ae414596f_18 ↔ matched check_a74ae414596f_18 e :=
  branch_iff check_a74ae414596f_18 e
example : tests check_a74ae414596f_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第二十二条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_a74ae414596f_22 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a74ae414596f_22 (e : Evidence) :
    review check_a74ae414596f_22 e = branch check_a74ae414596f_22 ↔ matched check_a74ae414596f_22 e :=
  branch_iff check_a74ae414596f_22 e
example : tests check_a74ae414596f_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第四十七条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_e5e4a3629762_47 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_e5e4a3629762_47 (e : Evidence) :
    review check_e5e4a3629762_47 e = branch check_e5e4a3629762_47 ↔ matched check_e5e4a3629762_47 e :=
  branch_iff check_e5e4a3629762_47 e
example : tests check_e5e4a3629762_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第八十七条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_18b607b76238_87 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_18b607b76238_87 (e : Evidence) :
    review check_18b607b76238_87 e = branch check_18b607b76238_87 ↔ matched check_18b607b76238_87 e :=
  branch_iff check_18b607b76238_87 e
example : tests check_18b607b76238_87 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第二十四条（节选）　除法律另有规定外，不得违背本人意志进行确定其是否患有精神障碍的医学检查。
另有规定例外核对
-/
def check_b498fa8ea938_24 : Rule :=
  ⟨"除", "法律另有规定", "外，不得违背本人意志进行确定其是否患有精神障碍的医学检查", .law, [], false⟩
theorem rule_b498fa8ea938_24 (e : Evidence) :
    review check_b498fa8ea938_24 e = branch check_b498fa8ea938_24 ↔ matched check_b498fa8ea938_24 e :=
  branch_iff check_b498fa8ea938_24 e
example : tests check_b498fa8ea938_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第三十三条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_f8399a4da9b8_33 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_f8399a4da9b8_33 (e : Evidence) :
    review check_f8399a4da9b8_33 e = branch check_f8399a4da9b8_33 ↔ matched check_f8399a4da9b8_33 e :=
  branch_iff check_f8399a4da9b8_33 e
example : tests check_f8399a4da9b8_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第二条（节选）　法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_b978bc9677f3_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_b978bc9677f3_2 (e : Evidence) :
    review check_b978bc9677f3_2 e = branch check_b978bc9677f3_2 ↔ matched check_b978bc9677f3_2 e :=
  branch_iff check_b978bc9677f3_2 e
example : tests check_b978bc9677f3_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第五条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_67c8054eef66_5 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_67c8054eef66_5 (e : Evidence) :
    review check_67c8054eef66_5 e = branch check_67c8054eef66_5 ↔ matched check_67c8054eef66_5 e :=
  branch_iff check_67c8054eef66_5 e
example : tests check_67c8054eef66_5 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第二十二条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出具体处罚规定的，从其规定。
另有规定援引核对
-/
def check_460ee8a1af61_22 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出具体处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_460ee8a1af61_22 (e : Evidence) :
    review check_460ee8a1af61_22 e = branch check_460ee8a1af61_22 ↔ matched check_460ee8a1af61_22 e :=
  branch_iff check_460ee8a1af61_22 e
example : tests check_460ee8a1af61_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第四十三条（节选）　违反本条例规定的行为，国家有关法律、法规已有法律责任规定的，从其规定。
另有规定援引核对
-/
def check_2d1d29bf5950_43 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已有法律责任规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_2d1d29bf5950_43 (e : Evidence) :
    review check_2d1d29bf5950_43 e = branch check_2d1d29bf5950_43 ↔ matched check_2d1d29bf5950_43 e :=
  branch_iff check_2d1d29bf5950_43 e
example : tests check_2d1d29bf5950_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
