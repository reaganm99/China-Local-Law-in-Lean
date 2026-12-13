import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第二十九条（节选）　再生资源回收交易市场应当对收购的再生资源根据不同材质、用途进行分类和初级加工，
对字限定与同案行为核对
-/
def check_66861cdfde92_29 : Rule :=
  ⟨"再生资源回收交易市场", false, .regarding, "收购的再生资源根据不同材质、用途", "进行", "分类和初级加工"⟩
theorem rule_66861cdfde92_29 (e : Evidence) :
    review check_66861cdfde92_29 e = .matched ↔ confirmed check_66861cdfde92_29 e :=
  matched_iff check_66861cdfde92_29 e
example : tests check_66861cdfde92_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第七十四条（节选）　常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_cbc36c1f145c_74 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究"⟩
theorem rule_cbc36c1f145c_74 (e : Evidence) :
    review check_cbc36c1f145c_74 e = .matched ↔ confirmed check_cbc36c1f145c_74 e :=
  matched_iff check_cbc36c1f145c_74 e
example : tests check_cbc36c1f145c_74 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二十九条（节选）　城乡规划确需修改的，组织编制机关应当对修改的必要性进行论证，
对字限定与同案行为核对
-/
def check_3b41a35a9a30_29 : Rule :=
  ⟨"城乡规划确需修改的，组织编制机关", false, .regarding, "修改的必要性", "进行", "论证"⟩
theorem rule_3b41a35a9a30_29 (e : Evidence) :
    review check_3b41a35a9a30_29 e = .matched ↔ confirmed check_3b41a35a9a30_29 e :=
  matched_iff check_3b41a35a9a30_29 e
example : tests check_3b41a35a9a30_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第十一条（节选）　市和区、县（市）工会应当与劳动保障、安全生产、卫生等政府有关部门加强工作联系，
与字限定与同案行为核对
-/
def check_fe5935cf430c_11 : Rule :=
  ⟨"市和区、县（市）工会", false, .withParty, "劳动保障、安全生产、卫生等政府有关部门", "加强", "工作联系"⟩
theorem rule_fe5935cf430c_11 (e : Evidence) :
    review check_fe5935cf430c_11 e = .matched ↔ confirmed check_fe5935cf430c_11 e :=
  matched_iff check_fe5935cf430c_11 e
example : tests check_fe5935cf430c_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第十八条（节选）　机关、企业事业单位、社会团体和其他社会组织应当将控制吸烟纳入本单位日常管理工作，
将字限定与同案行为核对
-/
def check_2b3a1814a6e5_18 : Rule :=
  ⟨"机关、企业事业单位、社会团体和其他社会组织", false, .object, "控制吸烟", "纳入", "本单位日常管理工作"⟩
theorem rule_2b3a1814a6e5_18 (e : Evidence) :
    review check_2b3a1814a6e5_18 e = .matched ↔ confirmed check_2b3a1814a6e5_18 e :=
  matched_iff check_2b3a1814a6e5_18 e
example : tests check_2b3a1814a6e5_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第二十四条（节选）　既有建筑节能改造应当与旧城区改造、建筑物修缮、区域性热源改造等结合进行。
与字限定与同案行为核对
-/
def check_55810b30d087_24 : Rule :=
  ⟨"既有建筑节能改造", false, .withParty, "旧城区改造、建筑物修缮、区域性热源改造等", "结合", "进行"⟩
theorem rule_55810b30d087_24 (e : Evidence) :
    review check_55810b30d087_24 e = .matched ↔ confirmed check_55810b30d087_24 e :=
  matched_iff check_55810b30d087_24 e
example : tests check_55810b30d087_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第四十八条（节选）　市和区、县（市）人民政府应当将污泥处置规划纳入本级人民政府城镇污水处理和再生利用设施建设规划，
将字限定与同案行为核对
-/
def check_f52b376657da_48 : Rule :=
  ⟨"市和区、县（市）人民政府", false, .object, "污泥处置规划", "纳入", "本级人民政府城镇污水处理和再生利用设施建设规划"⟩
theorem rule_f52b376657da_48 (e : Evidence) :
    review check_f52b376657da_48 e = .matched ↔ confirmed check_f52b376657da_48 e :=
  matched_iff check_f52b376657da_48 e
example : tests check_f52b376657da_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第二十六条（节选）　市和区、县（市）自然资源主管部门应当对湿地资源利用活动进行指导和监督，
对字限定与同案行为核对
-/
def check_72b2a6ac4a80_26 : Rule :=
  ⟨"市和区、县（市）自然资源主管部门", false, .regarding, "湿地资源利用活动", "进行", "指导和监督"⟩
theorem rule_72b2a6ac4a80_26 (e : Evidence) :
    review check_72b2a6ac4a80_26 e = .matched ↔ confirmed check_72b2a6ac4a80_26 e :=
  matched_iff check_72b2a6ac4a80_26 e
example : tests check_72b2a6ac4a80_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第二十五条（节选）　有关单位应当为献血者参加献血提供便利，
为字限定与同案行为核对
-/
def check_ba83d0091929_25 : Rule :=
  ⟨"有关单位", false, .forParty, "献血者参加献血", "提供", "便利"⟩
theorem rule_ba83d0091929_25 (e : Evidence) :
    review check_ba83d0091929_25 e = .matched ↔ confirmed check_ba83d0091929_25 e :=
  matched_iff check_ba83d0091929_25 e
example : tests check_ba83d0091929_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五十四条（节选）　科技、财政等部门应当对科学技术计划项目申报、评审、立项、执行和验收进行监督。
对字限定与同案行为核对
-/
def check_c66ead70a2b7_54 : Rule :=
  ⟨"科技、财政等部门", false, .regarding, "科学技术计划项目申报、评审、立项、执行和验收", "进行", "监督"⟩
theorem rule_c66ead70a2b7_54 (e : Evidence) :
    review check_c66ead70a2b7_54 e = .matched ↔ confirmed check_c66ead70a2b7_54 e :=
  matched_iff check_c66ead70a2b7_54 e
example : tests check_c66ead70a2b7_54 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第六条（节选）　市和区、县（市）人民政府应当对职业病防治工作给予经费保障。
对字限定与同案行为核对
-/
def check_2510e7210ace_6 : Rule :=
  ⟨"市和区、县（市）人民政府", false, .regarding, "职业病防治工作", "给予", "经费保障"⟩
theorem rule_2510e7210ace_6 (e : Evidence) :
    review check_2510e7210ace_6 e = .matched ↔ confirmed check_2510e7210ace_6 e :=
  matched_iff check_2510e7210ace_6 e
example : tests check_2510e7210ace_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第四条（节选）　邮政企业、快递企业应当为用户提供迅速、准确、安全、方便的服务，
为字限定与同案行为核对
-/
def check_b4208d65eeef_4 : Rule :=
  ⟨"邮政企业、快递企业", false, .forParty, "用户", "提供", "迅速、准确、安全、方便的服务"⟩
theorem rule_b4208d65eeef_4 (e : Evidence) :
    review check_b4208d65eeef_4 e = .matched ↔ confirmed check_b4208d65eeef_4 e :=
  matched_iff check_b4208d65eeef_4 e
example : tests check_b4208d65eeef_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第二十七条（节选）　具备条件的行业，可以在市级区域内开展工资集体协商。
在字限定与同案行为核对
-/
def check_eb56fef7b0da_27 : Rule :=
  ⟨"具备条件的行业，", true, .setting, "市级区域内", "开展", "工资集体协商"⟩
theorem rule_eb56fef7b0da_27 (e : Evidence) :
    review check_eb56fef7b0da_27 e = .matched ↔ confirmed check_eb56fef7b0da_27 e :=
  matched_iff check_eb56fef7b0da_27 e
example : tests check_eb56fef7b0da_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
