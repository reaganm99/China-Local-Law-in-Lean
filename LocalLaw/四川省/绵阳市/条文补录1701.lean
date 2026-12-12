import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第十七条（节选）　市、县（市、区）人民政府水行政主管部门应当加强农村饮用水安全工程建设和运行的监督管理。
加强工作
-/
def check_6b618fdf92f3_17 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .strengthen, "农村饮用水安全工程建设和运行的监督管理"⟩
theorem rule_6b618fdf92f3_17 (e : Evidence) :
    review check_6b618fdf92f3_17 e = .missing ↔ gap check_6b618fdf92f3_17 e :=
  gap_iff check_6b618fdf92f3_17 e
example : tests check_6b618fdf92f3_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当加强历史建筑和历史文化街区保护的研究、宣传工作，
加强工作
-/
def check_08d775fd3901_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "历史建筑和历史文化街区保护的研究、宣传工作"⟩
theorem rule_08d775fd3901_9 (e : Evidence) :
    review check_08d775fd3901_9 e = .missing ↔ gap check_08d775fd3901_9 e :=
  gap_iff check_08d775fd3901_9 e
example : tests check_08d775fd3901_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强历史文化遗址及其所依存的自然环境、人文环境的保护，
加强工作
-/
def check_c2bddb678f07_16 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "历史文化遗址及其所依存的自然环境、人文环境的保护"⟩
theorem rule_c2bddb678f07_16 (e : Evidence) :
    review check_c2bddb678f07_16 e = .missing ↔ gap check_c2bddb678f07_16 e :=
  gap_iff check_c2bddb678f07_16 e
example : tests check_c2bddb678f07_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第三十三条（节选）　城市管理主管部门、公安机关交通管理部门应当加强对互联网租赁自行车停放秩序的监督管理。
加强工作
-/
def check_cf3157517ad5_33 : Rule := ⟨"城市管理主管部门、公安机关交通管理部门", .strengthen, "对互联网租赁自行车停放秩序的监督管理"⟩
theorem rule_cf3157517ad5_33 (e : Evidence) :
    review check_cf3157517ad5_33 e = .missing ↔ gap check_cf3157517ad5_33 e :=
  gap_iff check_cf3157517ad5_33 e
example : tests check_cf3157517ad5_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当加强建筑垃圾消纳场所和中转场所建设。
加强工作
-/
def check_76429ab315e3_53 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "建筑垃圾消纳场所和中转场所建设"⟩
theorem rule_76429ab315e3_53 (e : Evidence) :
    review check_76429ab315e3_53 e = .missing ↔ gap check_76429ab315e3_53 e :=
  gap_iff check_76429ab315e3_53 e
example : tests check_76429ab315e3_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第四十一条（节选）　市、县（市、区）人民政府及其相关部门应当加强地下水环境风险管理和地下水水源补给保护，
加强工作
-/
def check_958467b713fd_41 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .strengthen, "地下水环境风险管理和地下水水源补给保护"⟩
theorem rule_958467b713fd_41 (e : Evidence) :
    review check_958467b713fd_41 e = .missing ↔ gap check_958467b713fd_41 e :=
  gap_iff check_958467b713fd_41 e
example : tests check_958467b713fd_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强社会心理服务体系建设，
加强工作
-/
def check_e431ec3760cc_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "社会心理服务体系建设"⟩
theorem rule_e431ec3760cc_22 (e : Evidence) :
    review check_e431ec3760cc_22 e = .missing ↔ gap check_e431ec3760cc_22 e :=
  gap_iff check_e431ec3760cc_22 e
example : tests check_e431ec3760cc_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
