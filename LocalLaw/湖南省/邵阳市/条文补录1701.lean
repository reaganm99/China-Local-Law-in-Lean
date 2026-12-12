import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第六条（节选）　县（市、区）人民政府应当加强对乡村公路的综合管理，
加强工作
-/
def check_193bcf9ccfb6_6 : Rule := ⟨"县（市、区）人民政府", .strengthen, "对乡村公路的综合管理"⟩
theorem rule_193bcf9ccfb6_6 (e : Evidence) :
    review check_193bcf9ccfb6_6 e = .missing ↔ gap check_193bcf9ccfb6_6 e :=
  gap_iff check_193bcf9ccfb6_6 e
example : tests check_193bcf9ccfb6_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市农村集中式饮用水安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强农村集中式饮用水供水工程建设、维护和管理工作。
加强工作
-/
def check_8f59b241da07_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "农村集中式饮用水供水工程建设、维护和管理工作"⟩
theorem rule_8f59b241da07_3 (e : Evidence) :
    review check_8f59b241da07_3 e = .missing ↔ gap check_8f59b241da07_3 e :=
  gap_iff check_8f59b241da07_3 e
example : tests check_8f59b241da07_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强对地方特色食品商标、专利、商业秘密、地理标志等知识产权保护，
加强工作
-/
def check_94c339873187_9 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对地方特色食品商标、专利、商业秘密、地理标志等知识产权保护"⟩
theorem rule_94c339873187_9 (e : Evidence) :
    review check_94c339873187_9 e = .missing ↔ gap check_94c339873187_9 e :=
  gap_iff check_94c339873187_9 e
example : tests check_94c339873187_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强生活垃圾、建筑垃圾等废弃物污染大气环境的防治工作，
加强工作
-/
def check_a75f9036b285_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "生活垃圾、建筑垃圾等废弃物污染大气环境的防治工作"⟩
theorem rule_a75f9036b285_14 (e : Evidence) :
    review check_a75f9036b285_14 e = .missing ↔ gap check_a75f9036b285_14 e :=
  gap_iff check_a75f9036b285_14 e
example : tests check_a75f9036b285_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当开展文明城市、文明村镇、文明单位、文明社区、文明家庭、文明校园等群众性精神文明创建活动。
开展活动
-/
def check_e495f8387536_21 : Rule := ⟨"市、县（市、区）人民政府", .conduct, "文明城市、文明村镇、文明单位、文明社区、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_e495f8387536_21 (e : Evidence) :
    review check_e495f8387536_21 e = .missing ↔ gap check_e495f8387536_21 e :=
  gap_iff check_e495f8387536_21 e
example : tests check_e495f8387536_21 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《邵阳市武冈历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a
原文节选
第三条（节选）　邵阳市人民政府及其相关主管部门应当加强对武冈历史文化名城保护的监督和指导；
加强工作
-/
def check_18fa914de3e6_3 : Rule := ⟨"邵阳市人民政府及其相关主管部门", .strengthen, "对武冈历史文化名城保护的监督和指导"⟩
theorem rule_18fa914de3e6_3 (e : Evidence) :
    review check_18fa914de3e6_3 e = .missing ↔ gap check_18fa914de3e6_3 e :=
  gap_iff check_18fa914de3e6_3 e
example : tests check_18fa914de3e6_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市社区戒毒社区康复条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6
原文节选
第十二条（节选）　市、县（市、区）人民政府应当组织具有心理咨询师资质的工作人员、社会工作者、群团志愿者等成立心理咨询师队伍，
组织活动
-/
def check_890f385df282_12 : Rule := ⟨"市、县（市、区）人民政府", .organize, "具有心理咨询师资质的工作人员、社会工作者、群团志愿者等成立心理咨询师队伍"⟩
theorem rule_890f385df282_12 (e : Evidence) :
    review check_890f385df282_12 e = .missing ↔ gap check_890f385df282_12 e :=
  gap_iff check_890f385df282_12 e
example : tests check_890f385df282_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对资江保护工作的领导，
加强工作
-/
def check_35b2af2797c6_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对资江保护工作的领导"⟩
theorem rule_35b2af2797c6_4 (e : Evidence) :
    review check_35b2af2797c6_4 e = .missing ↔ gap check_35b2af2797c6_4 e :=
  gap_iff check_35b2af2797c6_4 e
example : tests check_35b2af2797c6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强对资江流域水能资源梯级开发的控制和管理，
加强工作
-/
def check_35b2af2797c6_21 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对资江流域水能资源梯级开发的控制和管理"⟩
theorem rule_35b2af2797c6_21 (e : Evidence) :
    review check_35b2af2797c6_21 e = .missing ↔ gap check_35b2af2797c6_21 e :=
  gap_iff check_35b2af2797c6_21 e
example : tests check_35b2af2797c6_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强资江流域水域岸线管理保护，
加强工作
-/
def check_35b2af2797c6_23 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "资江流域水域岸线管理保护"⟩
theorem rule_35b2af2797c6_23 (e : Evidence) :
    review check_35b2af2797c6_23 e = .missing ↔ gap check_35b2af2797c6_23 e :=
  gap_iff check_35b2af2797c6_23 e
example : tests check_35b2af2797c6_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第十七条（节选）　邵水流域县级以上人民政府应当加强小流域治理，
加强工作
-/
def check_324d4842daa0_17 : Rule := ⟨"邵水流域县级以上人民政府", .strengthen, "小流域治理"⟩
theorem rule_324d4842daa0_17 (e : Evidence) :
    review check_324d4842daa0_17 e = .missing ↔ gap check_324d4842daa0_17 e :=
  gap_iff check_324d4842daa0_17 e
example : tests check_324d4842daa0_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
