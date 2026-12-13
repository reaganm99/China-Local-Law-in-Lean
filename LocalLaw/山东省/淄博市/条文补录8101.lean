import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第五条（节选）　市、区县人民政府应当将人防工程建设纳入国民经济和社会发展计划。
将字限定与同案行为核对
-/
def check_be37a6e5850b_5 : Rule :=
  ⟨"市、区县人民政府", false, .object, "人防工程建设", "纳入", "国民经济和社会发展计划"⟩
theorem rule_be37a6e5850b_5 (e : Evidence) :
    review check_be37a6e5850b_5 e = .matched ↔ confirmed check_be37a6e5850b_5 e :=
  matched_iff check_be37a6e5850b_5 e
example : tests check_be37a6e5850b_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第十三条（节选）　城市设计应当对重点区域建筑空间形态进行整体管控，
对字限定与同案行为核对
-/
def check_4e77e667146b_13 : Rule :=
  ⟨"城市设计", false, .regarding, "重点区域建筑空间形态", "进行", "整体管控"⟩
theorem rule_4e77e667146b_13 (e : Evidence) :
    review check_4e77e667146b_13 e = .matched ↔ confirmed check_4e77e667146b_13 e :=
  matched_iff check_4e77e667146b_13 e
example : tests check_4e77e667146b_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第七条（节选）　镇人民政府、街道办事处应当将养犬管理纳入基层社会治理，
将字限定与同案行为核对
-/
def check_6b7c0005acd7_7 : Rule :=
  ⟨"镇人民政府、街道办事处", false, .object, "养犬管理", "纳入", "基层社会治理"⟩
theorem rule_6b7c0005acd7_7 (e : Evidence) :
    review check_6b7c0005acd7_7 e = .matched ↔ confirmed check_6b7c0005acd7_7 e :=
  matched_iff check_6b7c0005acd7_7 e
example : tests check_6b7c0005acd7_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第五条（节选）　市、区县人民政府应当将国土绿化纳入国民经济和社会发展规划,增加绿化资金投入,提高绿化水平。
将字限定与同案行为核对
-/
def check_4eb250060ce2_5 : Rule :=
  ⟨"市、区县人民政府", false, .object, "国土绿化", "纳入", "国民经济和社会发展规划,增加绿化资金投入,提高绿化水平"⟩
theorem rule_4eb250060ce2_5 (e : Evidence) :
    review check_4eb250060ce2_5 e = .matched ↔ confirmed check_4eb250060ce2_5 e :=
  matched_iff check_4eb250060ce2_5 e
example : tests check_4eb250060ce2_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第二十五条（节选）　市、区县人民政府应当对绿化任务完成情况进行检查验收,根据检查验收结果对单位和有关责任人员进行考核和奖惩。
对字限定与同案行为核对
-/
def check_4eb250060ce2_25 : Rule :=
  ⟨"市、区县人民政府", false, .regarding, "绿化任务完成情况", "进行", "检查验收,根据检查验收结果对单位和有关责任人员进行考核和奖惩"⟩
theorem rule_4eb250060ce2_25 (e : Evidence) :
    review check_4eb250060ce2_25 e = .matched ↔ confirmed check_4eb250060ce2_25 e :=
  matched_iff check_4eb250060ce2_25 e
example : tests check_4eb250060ce2_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第九条（节选）　从事城乡建设活动的法人、其他组织和个人,应当对其形成的城乡建设档案真实性、准确性、完整性负责。
对字限定与同案行为核对
-/
def check_acc2d22a4989_9 : Rule :=
  ⟨"从事城乡建设活动的法人、其他组织和个人,", false, .regarding, "其形成的城乡建设档案真实性、准确性、完整性", "负责", ""⟩
theorem rule_acc2d22a4989_9 (e : Evidence) :
    review check_acc2d22a4989_9 e = .matched ↔ confirmed check_acc2d22a4989_9 e :=
  matched_iff check_acc2d22a4989_9 e
example : tests check_acc2d22a4989_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第二十六条（节选）　市、区县人民政府应当对做出突出成绩的志愿服务组织、志愿者给予表彰和奖励。
对字限定与同案行为核对
-/
def check_f9c9473f78d8_26 : Rule :=
  ⟨"市、区县人民政府", false, .regarding, "做出突出成绩的志愿服务组织、志愿者", "给予", "表彰和奖励"⟩
theorem rule_f9c9473f78d8_26 (e : Evidence) :
    review check_f9c9473f78d8_26 e = .matched ↔ confirmed check_f9c9473f78d8_26 e :=
  matched_iff check_f9c9473f78d8_26 e
example : tests check_f9c9473f78d8_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第四十条（节选）　市、区县水行政主管部门应当对用水单位的计划用水执行情况进行考核，
对字限定与同案行为核对
-/
def check_dc53312064fc_40 : Rule :=
  ⟨"市、区县水行政主管部门", false, .regarding, "用水单位的计划用水执行情况", "进行", "考核"⟩
theorem rule_dc53312064fc_40 (e : Evidence) :
    review check_dc53312064fc_40 e = .matched ↔ confirmed check_dc53312064fc_40 e :=
  matched_iff check_dc53312064fc_40 e
example : tests check_dc53312064fc_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
