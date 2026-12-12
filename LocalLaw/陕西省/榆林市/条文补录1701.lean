import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其相关部门应当加强农村环境整治和保护，
加强工作
-/
def check_e047652abb26_32 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .strengthen, "农村环境整治和保护"⟩
theorem rule_e047652abb26_32 (e : Evidence) :
    review check_e047652abb26_32 e = .missing ↔ gap check_e047652abb26_32 e :=
  gap_iff check_e047652abb26_32 e
example : tests check_e047652abb26_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对无定河流域水污染防治工作的组织领导，
加强工作
-/
def check_4454751c6179_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对无定河流域水污染防治工作的组织领导"⟩
theorem rule_4454751c6179_5 (e : Evidence) :
    review check_4454751c6179_5 e = .missing ↔ gap check_4454751c6179_5 e :=
  gap_iff check_4454751c6179_5 e
example : tests check_4454751c6179_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当组织开展无定河流域地下水污染状况调查，
组织开展活动
-/
def check_4454751c6179_31 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "无定河流域地下水污染状况调查"⟩
theorem rule_4454751c6179_31 (e : Evidence) :
    review check_4454751c6179_31 e = .missing ↔ gap check_4454751c6179_31 e :=
  gap_iff check_4454751c6179_31 e
example : tests check_4454751c6179_31 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第三十六条（节选）　无定河流域石油开采单位应当加强输油管线的安全管理，
加强工作
-/
def check_4454751c6179_36 : Rule := ⟨"无定河流域石油开采单位", .strengthen, "输油管线的安全管理"⟩
theorem rule_4454751c6179_36 (e : Evidence) :
    review check_4454751c6179_36 e = .missing ↔ gap check_4454751c6179_36 e :=
  gap_iff check_4454751c6179_36 e
example : tests check_4454751c6179_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第五十五条（节选）　市、县（市、区）、乡（镇）人民政府应当组织开展无定河流域内的黑臭水体调查和治理工作，
组织开展活动
-/
def check_4454751c6179_55 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府", .organizeConduct, "无定河流域内的黑臭水体调查和治理工作"⟩
theorem rule_4454751c6179_55 (e : Evidence) :
    review check_4454751c6179_55 e = .missing ↔ gap check_4454751c6179_55 e :=
  gap_iff check_4454751c6179_55 e
example : tests check_4454751c6179_55 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对机动车停车工作的组织领导，
加强工作
-/
def check_1e93dbdc540a_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对机动车停车工作的组织领导"⟩
theorem rule_1e93dbdc540a_5 (e : Evidence) :
    review check_1e93dbdc540a_5 e = .missing ↔ gap check_1e93dbdc540a_5 e :=
  gap_iff check_1e93dbdc540a_5 e
example : tests check_1e93dbdc540a_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第四条（节选）　市、县（市、区）气象主管机构应当加强对重点单位气象灾害防御工作的指导、监督和管理。
加强工作
-/
def check_bfac67d6177d_4 : Rule := ⟨"市、县（市、区）气象主管机构", .strengthen, "对重点单位气象灾害防御工作的指导、监督和管理"⟩
theorem rule_bfac67d6177d_4 (e : Evidence) :
    review check_bfac67d6177d_4 e = .missing ↔ gap check_bfac67d6177d_4 e :=
  gap_iff check_bfac67d6177d_4 e
example : tests check_bfac67d6177d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第七条（节选）　市、县（市、区）人民政府发展和改革、工信、商务、文化旅游、市场监督管理、邮政管理等有关部门单位应当加强产品生产和流通过程管理，
加强工作
-/
def check_470d261d03ac_7 : Rule := ⟨"市、县（市、区）人民政府发展和改革、工信、商务、文化旅游、市场监督管理、邮政管理等有关部门单位", .strengthen, "产品生产和流通过程管理"⟩
theorem rule_470d261d03ac_7 (e : Evidence) :
    review check_470d261d03ac_7 e = .missing ↔ gap check_470d261d03ac_7 e :=
  gap_iff check_470d261d03ac_7 e
example : tests check_470d261d03ac_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加强生活垃圾焚烧利用处理能力建设，
加强工作
-/
def check_470d261d03ac_12 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "生活垃圾焚烧利用处理能力建设"⟩
theorem rule_470d261d03ac_12 (e : Evidence) :
    review check_470d261d03ac_12 e = .missing ↔ gap check_470d261d03ac_12 e :=
  gap_iff check_470d261d03ac_12 e
example : tests check_470d261d03ac_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第四条（节选）　市、靖边县人民政府应当加强对统万城遗址保护工作的领导，
加强工作
-/
def check_e57a31b82af3_4 : Rule := ⟨"市、靖边县人民政府", .strengthen, "对统万城遗址保护工作的领导"⟩
theorem rule_e57a31b82af3_4 (e : Evidence) :
    review check_e57a31b82af3_4 e = .missing ↔ gap check_e57a31b82af3_4 e :=
  gap_iff check_e57a31b82af3_4 e
example : tests check_e57a31b82af3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第二十五条（节选）　市、靖边县人民政府及其有关部门和单位应当组织引导支持高等院校、科研机构和专家学者等开展统万城遗址相关的科学研究、学术交流、跨区域交流合作，
组织活动
-/
def check_e57a31b82af3_25 : Rule := ⟨"市、靖边县人民政府及其有关部门和单位", .organize, "引导支持高等院校、科研机构和专家学者等开展统万城遗址相关的科学研究、学术交流、跨区域交流合作"⟩
theorem rule_e57a31b82af3_25 (e : Evidence) :
    review check_e57a31b82af3_25 e = .missing ↔ gap check_e57a31b82af3_25 e :=
  gap_iff check_e57a31b82af3_25 e
example : tests check_e57a31b82af3_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第二十四条（节选）　市、县(市、区)人民政府应当开展水资源确权登记。
开展活动
-/
def check_749cf656eb43_24 : Rule := ⟨"市、县(市、区)人民政府", .conduct, "水资源确权登记"⟩
theorem rule_749cf656eb43_24 (e : Evidence) :
    review check_749cf656eb43_24 e = .missing ↔ gap check_749cf656eb43_24 e :=
  gap_iff check_749cf656eb43_24 e
example : tests check_749cf656eb43_24 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第十六条（节选）　市、县（市、区）人民政府及其文化和旅游、教育、人力资源和社会保障等部门应当加强陕北民歌人才队伍建设，
加强工作
-/
def check_ec45eede29ec_16 : Rule := ⟨"市、县（市、区）人民政府及其文化和旅游、教育、人力资源和社会保障等部门", .strengthen, "陕北民歌人才队伍建设"⟩
theorem rule_ec45eede29ec_16 (e : Evidence) :
    review check_ec45eede29ec_16 e = .missing ↔ gap check_ec45eede29ec_16 e :=
  gap_iff check_ec45eede29ec_16 e
example : tests check_ec45eede29ec_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十条（节选）　市、县（市、区）人民政府及其文化和旅游主管部门应当加强宣传推广陕北民歌，
加强工作
-/
def check_ec45eede29ec_20 : Rule := ⟨"市、县（市、区）人民政府及其文化和旅游主管部门", .strengthen, "宣传推广陕北民歌"⟩
theorem rule_ec45eede29ec_20 (e : Evidence) :
    review check_ec45eede29ec_20 e = .missing ↔ gap check_ec45eede29ec_20 e :=
  gap_iff check_ec45eede29ec_20 e
example : tests check_ec45eede29ec_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
