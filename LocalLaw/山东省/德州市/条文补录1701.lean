import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第七条（节选）　市、乐陵市人民政府林业主管部门应当加强乐陵金丝小枣种质资源的保护与利用，
加强工作
-/
def check_44f21b9e8bee_7 : Rule := ⟨"市、乐陵市人民政府林业主管部门", .strengthen, "乐陵金丝小枣种质资源的保护与利用"⟩
theorem rule_44f21b9e8bee_7 (e : Evidence) :
    review check_44f21b9e8bee_7 e = .missing ↔ gap check_44f21b9e8bee_7 e :=
  gap_iff check_44f21b9e8bee_7 e
example : tests check_44f21b9e8bee_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三十二条（节选）　市、县（市、区）人民政府林业、市场监管主管部门应当加强乐陵金丝小枣及其制品质量安全检测和监督管理，
加强工作
-/
def check_44f21b9e8bee_32 : Rule := ⟨"市、县（市、区）人民政府林业、市场监管主管部门", .strengthen, "乐陵金丝小枣及其制品质量安全检测和监督管理"⟩
theorem rule_44f21b9e8bee_32 (e : Evidence) :
    review check_44f21b9e8bee_32 e = .missing ↔ gap check_44f21b9e8bee_32 e :=
  gap_iff check_44f21b9e8bee_32 e
example : tests check_44f21b9e8bee_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三十五条（节选）　市、县（市、区）人民政府林业、市场监管、农业农村等主管部门和公安机关应当加强执法衔接，
加强工作
-/
def check_44f21b9e8bee_35 : Rule := ⟨"市、县（市、区）人民政府林业、市场监管、农业农村等主管部门和公安机关", .strengthen, "执法衔接"⟩
theorem rule_44f21b9e8bee_35 (e : Evidence) :
    review check_44f21b9e8bee_35 e = .missing ↔ gap check_44f21b9e8bee_35 e :=
  gap_iff check_44f21b9e8bee_35 e
example : tests check_44f21b9e8bee_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第十三条（节选）　市、县（市、区）人民政府应当组织建立知识产权公共服务平台，
组织活动
-/
def check_8c5dca763ec2_13 : Rule := ⟨"市、县（市、区）人民政府", .organize, "建立知识产权公共服务平台"⟩
theorem rule_8c5dca763ec2_13 (e : Evidence) :
    review check_8c5dca763ec2_13 e = .missing ↔ gap check_8c5dca763ec2_13 e :=
  gap_iff check_8c5dca763ec2_13 e
example : tests check_8c5dca763ec2_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第二十二条（节选）　市人民政府有关部门应当加强政务服务移动应用建设，
加强工作
-/
def check_8c5dca763ec2_22 : Rule := ⟨"市人民政府有关部门", .strengthen, "政务服务移动应用建设"⟩
theorem rule_8c5dca763ec2_22 (e : Evidence) :
    review check_8c5dca763ec2_22 e = .missing ↔ gap check_8c5dca763ec2_22 e :=
  gap_iff check_8c5dca763ec2_22 e
example : tests check_8c5dca763ec2_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第三十八条（节选）　国家机关应当加强法治宣传教育，
加强工作
-/
def check_8c5dca763ec2_38 : Rule := ⟨"国家机关", .strengthen, "法治宣传教育"⟩
theorem rule_8c5dca763ec2_38 (e : Evidence) :
    review check_8c5dca763ec2_38 e = .missing ↔ gap check_8c5dca763ec2_38 e :=
  gap_iff check_8c5dca763ec2_38 e
example : tests check_8c5dca763ec2_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_8d0b85326c95_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_8d0b85326c95_5 (e : Evidence) :
    review check_8d0b85326c95_5 e = .missing ↔ gap check_8d0b85326c95_5 e :=
  gap_iff check_8d0b85326c95_5 e
example : tests check_8d0b85326c95_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四十六条（节选）　市、县（市、区）人民政府及其有关部门应当组织推行长期护理保险制度，
组织活动
-/
def check_ea2533851d58_46 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .organize, "推行长期护理保险制度"⟩
theorem rule_ea2533851d58_46 (e : Evidence) :
    review check_ea2533851d58_46 e = .missing ↔ gap check_ea2533851d58_46 e :=
  gap_iff check_ea2533851d58_46 e
example : tests check_ea2533851d58_46 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强反餐饮浪费工作的组织领导，
加强工作
-/
def check_7762918f51a3_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "反餐饮浪费工作的组织领导"⟩
theorem rule_7762918f51a3_4 (e : Evidence) :
    review check_7762918f51a3_4 e = .missing ↔ gap check_7762918f51a3_4 e :=
  gap_iff check_7762918f51a3_4 e
example : tests check_7762918f51a3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当组织开展城乡供水的宣传教育，
组织开展活动
-/
def check_85f4f6db0340_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .organizeConduct, "城乡供水的宣传教育"⟩
theorem rule_85f4f6db0340_8 (e : Evidence) :
    review check_85f4f6db0340_8 e = .missing ↔ gap check_85f4f6db0340_8 e :=
  gap_iff check_85f4f6db0340_8 e
example : tests check_85f4f6db0340_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第八条（节选）　市、大运河沿线县（区）人民政府及其有关部门应当加强大运河文化遗产保护的宣传教育，
加强工作
-/
def check_c277aa3a10cc_8 : Rule := ⟨"市、大运河沿线县（区）人民政府及其有关部门", .strengthen, "大运河文化遗产保护的宣传教育"⟩
theorem rule_c277aa3a10cc_8 (e : Evidence) :
    review check_c277aa3a10cc_8 e = .missing ↔ gap check_c277aa3a10cc_8 e :=
  gap_iff check_c277aa3a10cc_8 e
example : tests check_c277aa3a10cc_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第十二条（节选）　市、有关县（市、区）人民政府应当加强扒鸡文化的保护与传承，
加强工作
-/
def check_5203a01d21d4_12 : Rule := ⟨"市、有关县（市、区）人民政府", .strengthen, "扒鸡文化的保护与传承"⟩
theorem rule_5203a01d21d4_12 (e : Evidence) :
    review check_5203a01d21d4_12 e = .missing ↔ gap check_5203a01d21d4_12 e :=
  gap_iff check_5203a01d21d4_12 e
example : tests check_5203a01d21d4_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第十九条（节选）　市、有关县（市、区）人民政府文化和旅游部门应当组织开发扒鸡文化旅游项目，
组织活动
-/
def check_5203a01d21d4_19 : Rule := ⟨"市、有关县（市、区）人民政府文化和旅游部门", .organize, "开发扒鸡文化旅游项目"⟩
theorem rule_5203a01d21d4_19 (e : Evidence) :
    review check_5203a01d21d4_19 e = .missing ↔ gap check_5203a01d21d4_19 e :=
  gap_iff check_5203a01d21d4_19 e
example : tests check_5203a01d21d4_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第二十条（节选）　市、有关县（市、区）人民政府市场监管部门应当加强扒鸡食品安全、知识产权等监督管理，
加强工作
-/
def check_5203a01d21d4_20 : Rule := ⟨"市、有关县（市、区）人民政府市场监管部门", .strengthen, "扒鸡食品安全、知识产权等监督管理"⟩
theorem rule_5203a01d21d4_20 (e : Evidence) :
    review check_5203a01d21d4_20 e = .missing ↔ gap check_5203a01d21d4_20 e :=
  gap_iff check_5203a01d21d4_20 e
example : tests check_5203a01d21d4_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第二十七条（节选）　市、县（市、区）精神文明建设委员会应当组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动，
组织开展活动
-/
def check_ca88c5c4a100_27 : Rule := ⟨"市、县（市、区）精神文明建设委员会", .organizeConduct, "文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动"⟩
theorem rule_ca88c5c4a100_27 (e : Evidence) :
    review check_ca88c5c4a100_27 e = .missing ↔ gap check_ca88c5c4a100_27 e :=
  gap_iff check_ca88c5c4a100_27 e
example : tests check_ca88c5c4a100_27 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强对城乡生活垃圾分类管理工作的统一领导，
加强工作
-/
def check_ca88c5c4a100_31 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城乡生活垃圾分类管理工作的统一领导"⟩
theorem rule_ca88c5c4a100_31 (e : Evidence) :
    review check_ca88c5c4a100_31 e = .missing ↔ gap check_ca88c5c4a100_31 e :=
  gap_iff check_ca88c5c4a100_31 e
example : tests check_ca88c5c4a100_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第十六条（节选）　农业农村主管部门应当加强高标准农田建设项目事前、事中、事后的监督检查，
加强工作
-/
def check_26e356267ebd_16 : Rule := ⟨"农业农村主管部门", .strengthen, "高标准农田建设项目事前、事中、事后的监督检查"⟩
theorem rule_26e356267ebd_16 (e : Evidence) :
    review check_26e356267ebd_16 e = .missing ↔ gap check_26e356267ebd_16 e :=
  gap_iff check_26e356267ebd_16 e
example : tests check_26e356267ebd_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
