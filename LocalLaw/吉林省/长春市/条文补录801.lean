import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第三条（节选）　市人民政府有关部门应当按照各自职责，依法做好相关监督管理工作。
职责分工事项
-/
def check_af72032b615f_3 : Rule := ⟨.allocated, "市人民政府有关部门", "依法做好相关监督管理工作"⟩
theorem rule_af72032b615f_3 (x : Record) :
    assess check_af72032b615f_3 x = .missing ↔
      x.inScope check_af72032b615f_3.office check_af72032b615f_3.matter = .yes ∧
      allocation check_af72032b615f_3 x = .yes ∧ x.performed check_af72032b615f_3.office check_af72032b615f_3.matter = .no :=
  missing_iff _ _
example : tests check_af72032b615f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第三条（节选）　市人民政府有关部门应当按照各自职责做好相关工作。
职责分工事项
-/
def check_d78400280e99_3 : Rule := ⟨.allocated, "市人民政府有关部门", "做好相关工作"⟩
theorem rule_d78400280e99_3 (x : Record) :
    assess check_d78400280e99_3 x = .missing ↔
      x.inScope check_d78400280e99_3.office check_d78400280e99_3.matter = .yes ∧
      allocation check_d78400280e99_3 x = .yes ∧ x.performed check_d78400280e99_3.office check_d78400280e99_3.matter = .no :=
  missing_iff _ _
example : tests check_d78400280e99_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五条（节选）　农业农村主管部门负责乡村振兴促进工作的统筹协调、宏观指导和监督检查。
直接负责事项
-/
def check_d99aee4c0f45_5 : Rule := ⟨.direct, "农业农村主管部门", "乡村振兴促进工作的统筹协调、宏观指导和监督检查"⟩
theorem rule_d99aee4c0f45_5 (x : Record) :
    assess check_d99aee4c0f45_5 x = .missing ↔
      x.inScope check_d99aee4c0f45_5.office check_d99aee4c0f45_5.matter = .yes ∧
      allocation check_d99aee4c0f45_5 x = .yes ∧ x.performed check_d99aee4c0f45_5.office check_d99aee4c0f45_5.matter = .no :=
  missing_iff _ _
example : tests check_d99aee4c0f45_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十九条（节选）　市、县（市）区人民政府发展改革、财政、农业农村、审计等有关部门应当按照各自职责对农业农村投入优先保障机制的落实情况、乡村振兴资金使用和绩效等情况实施监督。
职责分工事项
-/
def check_d99aee4c0f45_59 : Rule := ⟨.allocated, "市、县（市）区人民政府发展改革、财政、农业农村、审计等有关部门", "对农业农村投入优先保障机制的落实情况、乡村振兴资金使用和绩效等情况实施监督"⟩
theorem rule_d99aee4c0f45_59 (x : Record) :
    assess check_d99aee4c0f45_59 x = .missing ↔
      x.inScope check_d99aee4c0f45_59.office check_d99aee4c0f45_59.matter = .yes ∧
      allocation check_d99aee4c0f45_59 x = .yes ∧ x.performed check_d99aee4c0f45_59.office check_d99aee4c0f45_59.matter = .no :=
  missing_iff _ _
example : tests check_d99aee4c0f45_59 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第六条（节选）　其他有关部门按照各自职责做好有关人才工作。
职责分工事项
-/
def check_fd0676113048_6 : Rule := ⟨.allocated, "其他有关部门", "做好有关人才工作"⟩
theorem rule_fd0676113048_6 (x : Record) :
    assess check_fd0676113048_6 x = .missing ↔
      x.inScope check_fd0676113048_6.office check_fd0676113048_6.matter = .yes ∧
      allocation check_fd0676113048_6 x = .yes ∧ x.performed check_fd0676113048_6.office check_fd0676113048_6.matter = .no :=
  missing_iff _ _
example : tests check_fd0676113048_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第五条（节选）　市人民政府主管企业负担监督管理工作的部门负责本行政区域内企业负担监督管理工作。
直接负责事项
-/
def check_b9d7096a1780_5 : Rule := ⟨.direct, "市人民政府主管企业负担监督管理工作的部门", "本行政区域内企业负担监督管理工作"⟩
theorem rule_b9d7096a1780_5 (x : Record) :
    assess check_b9d7096a1780_5 x = .missing ↔
      x.inScope check_b9d7096a1780_5.office check_b9d7096a1780_5.matter = .yes ∧
      allocation check_b9d7096a1780_5 x = .yes ∧ x.performed check_b9d7096a1780_5.office check_b9d7096a1780_5.matter = .no :=
  missing_iff _ _
example : tests check_b9d7096a1780_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第五条（节选）　市城市供水主管部门负责本市城市和城市供水管网覆盖范围内的供水管理工作。
直接负责事项
-/
def check_7b8391d0e3f8_5 : Rule := ⟨.direct, "市城市供水主管部门", "本市城市和城市供水管网覆盖范围内的供水管理工作"⟩
theorem rule_7b8391d0e3f8_5 (x : Record) :
    assess check_7b8391d0e3f8_5 x = .missing ↔
      x.inScope check_7b8391d0e3f8_5.office check_7b8391d0e3f8_5.matter = .yes ∧
      allocation check_7b8391d0e3f8_5 x = .yes ∧ x.performed check_7b8391d0e3f8_5.office check_7b8391d0e3f8_5.matter = .no :=
  missing_iff _ _
example : tests check_7b8391d0e3f8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第五十一条（节选）　县（市）区农村供水主管部门负责农村饮用水安全工程的规划、建设和管理等工作。
直接负责事项
-/
def check_7b8391d0e3f8_51 : Rule := ⟨.direct, "县（市）区农村供水主管部门", "农村饮用水安全工程的规划、建设和管理等工作"⟩
theorem rule_7b8391d0e3f8_51 (x : Record) :
    assess check_7b8391d0e3f8_51 x = .missing ↔
      x.inScope check_7b8391d0e3f8_51.office check_7b8391d0e3f8_51.matter = .yes ∧
      allocation check_7b8391d0e3f8_51 x = .yes ∧ x.performed check_7b8391d0e3f8_51.office check_7b8391d0e3f8_51.matter = .no :=
  missing_iff _ _
example : tests check_7b8391d0e3f8_51 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第四条（节选）　其他有关部门在各自职责范围内负责促进中小企业发展相关工作。
职责分工事项
-/
def check_4fb0b796d6ac_4 : Rule := ⟨.allocated, "其他有关部门", "负责促进中小企业发展相关工作"⟩
theorem rule_4fb0b796d6ac_4 (x : Record) :
    assess check_4fb0b796d6ac_4 x = .missing ↔
      x.inScope check_4fb0b796d6ac_4.office check_4fb0b796d6ac_4.matter = .yes ∧
      allocation check_4fb0b796d6ac_4 x = .yes ∧ x.performed check_4fb0b796d6ac_4.office check_4fb0b796d6ac_4.matter = .no :=
  missing_iff _ _
example : tests check_4fb0b796d6ac_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第五条（节选）　县（市）区民政部门负责组织实施本行政区域内养老服务工作。
直接负责事项
-/
def check_1f7058b70cb9_5 : Rule := ⟨.direct, "县（市）区民政部门", "组织实施本行政区域内养老服务工作"⟩
theorem rule_1f7058b70cb9_5 (x : Record) :
    assess check_1f7058b70cb9_5 x = .missing ↔
      x.inScope check_1f7058b70cb9_5.office check_1f7058b70cb9_5.matter = .yes ∧
      allocation check_1f7058b70cb9_5 x = .yes ∧ x.performed check_1f7058b70cb9_5.office check_1f7058b70cb9_5.matter = .no :=
  missing_iff _ _
example : tests check_1f7058b70cb9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第六条（节选）　市、县（市）、区农业机械管理部门负责本行政区域内的农业机械行政管理工作。
直接负责事项
-/
def check_9a302beea501_6 : Rule := ⟨.direct, "市、县（市）、区农业机械管理部门", "本行政区域内的农业机械行政管理工作"⟩
theorem rule_9a302beea501_6 (x : Record) :
    assess check_9a302beea501_6 x = .missing ↔
      x.inScope check_9a302beea501_6.office check_9a302beea501_6.matter = .yes ∧
      allocation check_9a302beea501_6 x = .yes ∧ x.performed check_9a302beea501_6.office check_9a302beea501_6.matter = .no :=
  missing_iff _ _
example : tests check_9a302beea501_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第三十一条（节选）　市、县（市）、区农业机械管理部门负责农业机械从业人员的培训管理工作。
直接负责事项
-/
def check_9a302beea501_31 : Rule := ⟨.direct, "市、县（市）、区农业机械管理部门", "农业机械从业人员的培训管理工作"⟩
theorem rule_9a302beea501_31 (x : Record) :
    assess check_9a302beea501_31 x = .missing ↔
      x.inScope check_9a302beea501_31.office check_9a302beea501_31.matter = .yes ∧
      allocation check_9a302beea501_31 x = .yes ∧ x.performed check_9a302beea501_31.office check_9a302beea501_31.matter = .no :=
  missing_iff _ _
example : tests check_9a302beea501_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第六条（节选）　市、县（市）区人民政府水行政主管部门负责本行政区域内农村供水工程建设以及运行管护的监督管理工作。
直接负责事项
-/
def check_6c3174938729_6 : Rule := ⟨.direct, "市、县（市）区人民政府水行政主管部门", "本行政区域内农村供水工程建设以及运行管护的监督管理工作"⟩
theorem rule_6c3174938729_6 (x : Record) :
    assess check_6c3174938729_6 x = .missing ↔
      x.inScope check_6c3174938729_6.office check_6c3174938729_6.matter = .yes ∧
      allocation check_6c3174938729_6 x = .yes ∧ x.performed check_6c3174938729_6.office check_6c3174938729_6.matter = .no :=
  missing_iff _ _
example : tests check_6c3174938729_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第五条（节选）　市、县（市）区农业农村主管部门负责本行政区域内农村环境治理的综合协调和组织推动工作。
直接负责事项
-/
def check_b66879de6dcf_5 : Rule := ⟨.direct, "市、县（市）区农业农村主管部门", "本行政区域内农村环境治理的综合协调和组织推动工作"⟩
theorem rule_b66879de6dcf_5 (x : Record) :
    assess check_b66879de6dcf_5 x = .missing ↔
      x.inScope check_b66879de6dcf_5.office check_b66879de6dcf_5.matter = .yes ∧
      allocation check_b66879de6dcf_5 x = .yes ∧ x.performed check_b66879de6dcf_5.office check_b66879de6dcf_5.matter = .no :=
  missing_iff _ _
example : tests check_b66879de6dcf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第四条（节选）　市、县（市）、双阳区、九台区畜牧兽医主管部门负责所辖区域动物诊疗机构的管理工作。
直接负责事项
-/
def check_05eda03d566b_4 : Rule := ⟨.direct, "市、县（市）、双阳区、九台区畜牧兽医主管部门", "所辖区域动物诊疗机构的管理工作"⟩
theorem rule_05eda03d566b_4 (x : Record) :
    assess check_05eda03d566b_4 x = .missing ↔
      x.inScope check_05eda03d566b_4.office check_05eda03d566b_4.matter = .yes ∧
      allocation check_05eda03d566b_4 x = .yes ∧ x.performed check_05eda03d566b_4.office check_05eda03d566b_4.matter = .no :=
  missing_iff _ _
example : tests check_05eda03d566b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文节选
第五条（节选）　市生态环境主管部门负责本市行政区域内危险废物污染环境防治工作的统一监督管理。
直接负责事项
-/
def check_2f418fe841d4_5 : Rule := ⟨.direct, "市生态环境主管部门", "本市行政区域内危险废物污染环境防治工作的统一监督管理"⟩
theorem rule_2f418fe841d4_5 (x : Record) :
    assess check_2f418fe841d4_5 x = .missing ↔
      x.inScope check_2f418fe841d4_5.office check_2f418fe841d4_5.matter = .yes ∧
      allocation check_2f418fe841d4_5 x = .yes ∧ x.performed check_2f418fe841d4_5.office check_2f418fe841d4_5.matter = .no :=
  missing_iff _ _
example : tests check_2f418fe841d4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第五条（节选）　市、县（市）区人民政府负责本辖区内历史文化名城的保护和监督管理工作。
直接负责事项
-/
def check_f7ea3c4dc2b8_5 : Rule := ⟨.direct, "市、县（市）区人民政府", "本辖区内历史文化名城的保护和监督管理工作"⟩
theorem rule_f7ea3c4dc2b8_5 (x : Record) :
    assess check_f7ea3c4dc2b8_5 x = .missing ↔
      x.inScope check_f7ea3c4dc2b8_5.office check_f7ea3c4dc2b8_5.matter = .yes ∧
      allocation check_f7ea3c4dc2b8_5 x = .yes ∧ x.performed check_f7ea3c4dc2b8_5.office check_f7ea3c4dc2b8_5.matter = .no :=
  missing_iff _ _
example : tests check_f7ea3c4dc2b8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第七条（节选）　市规划和自然资源主管部门负责历史文化名城保护的规划管理工作。
直接负责事项
-/
def check_f7ea3c4dc2b8_7 : Rule := ⟨.direct, "市规划和自然资源主管部门", "历史文化名城保护的规划管理工作"⟩
theorem rule_f7ea3c4dc2b8_7 (x : Record) :
    assess check_f7ea3c4dc2b8_7 x = .missing ↔
      x.inScope check_f7ea3c4dc2b8_7.office check_f7ea3c4dc2b8_7.matter = .yes ∧
      allocation check_f7ea3c4dc2b8_7 x = .yes ∧ x.performed check_f7ea3c4dc2b8_7.office check_f7ea3c4dc2b8_7.matter = .no :=
  missing_iff _ _
example : tests check_f7ea3c4dc2b8_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第四条（节选）　市、县（市）区人民政府负责本行政区域内的房屋征收与补偿工作。
直接负责事项
-/
def check_71d2fef7b361_4 : Rule := ⟨.direct, "市、县（市）区人民政府", "本行政区域内的房屋征收与补偿工作"⟩
theorem rule_71d2fef7b361_4 (x : Record) :
    assess check_71d2fef7b361_4 x = .missing ↔
      x.inScope check_71d2fef7b361_4.office check_71d2fef7b361_4.matter = .yes ∧
      allocation check_71d2fef7b361_4 x = .yes ∧ x.performed check_71d2fef7b361_4.office check_71d2fef7b361_4.matter = .no :=
  missing_iff _ _
example : tests check_71d2fef7b361_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第四条（节选）　公安、建设、规划和自然资源等部门应当按照各自的职责分工，负责有关的地名管理工作。
职责分工事项
-/
def check_9a81fb0719e0_4 : Rule := ⟨.allocated, "公安、建设、规划和自然资源等部门", "负责有关的地名管理工作"⟩
theorem rule_9a81fb0719e0_4 (x : Record) :
    assess check_9a81fb0719e0_4 x = .missing ↔
      x.inScope check_9a81fb0719e0_4.office check_9a81fb0719e0_4.matter = .yes ∧
      allocation check_9a81fb0719e0_4 x = .yes ∧ x.performed check_9a81fb0719e0_4.office check_9a81fb0719e0_4.matter = .no :=
  missing_iff _ _
example : tests check_9a81fb0719e0_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第四条（节选）　市建设主管部门负责本市地震安全性评价的监督管理工作。
直接负责事项
-/
def check_2a6b89065aaa_4 : Rule := ⟨.direct, "市建设主管部门", "本市地震安全性评价的监督管理工作"⟩
theorem rule_2a6b89065aaa_4 (x : Record) :
    assess check_2a6b89065aaa_4 x = .missing ↔
      x.inScope check_2a6b89065aaa_4.office check_2a6b89065aaa_4.matter = .yes ∧
      allocation check_2a6b89065aaa_4 x = .yes ∧ x.performed check_2a6b89065aaa_4.office check_2a6b89065aaa_4.matter = .no :=
  missing_iff _ _
example : tests check_2a6b89065aaa_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第六条（节选）　市、县（市）区城乡社区治理部门负责本行政区域内社区治理的统筹协调、综合指导和检查考核等工作。
直接负责事项
-/
def check_913c11d90d70_6 : Rule := ⟨.direct, "市、县（市）区城乡社区治理部门", "本行政区域内社区治理的统筹协调、综合指导和检查考核等工作"⟩
theorem rule_913c11d90d70_6 (x : Record) :
    assess check_913c11d90d70_6 x = .missing ↔
      x.inScope check_913c11d90d70_6.office check_913c11d90d70_6.matter = .yes ∧
      allocation check_913c11d90d70_6 x = .yes ∧ x.performed check_913c11d90d70_6.office check_913c11d90d70_6.matter = .no :=
  missing_iff _ _
example : tests check_913c11d90d70_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第三条（节选）　有关行政管理部门应当按照各自职责，依法做好城乡规划管理的相关工作。
职责分工事项
-/
def check_5152916e18a2_3 : Rule := ⟨.allocated, "有关行政管理部门", "依法做好城乡规划管理的相关工作"⟩
theorem rule_5152916e18a2_3 (x : Record) :
    assess check_5152916e18a2_3 x = .missing ↔
      x.inScope check_5152916e18a2_3.office check_5152916e18a2_3.matter = .yes ∧
      allocation check_5152916e18a2_3 x = .yes ∧ x.performed check_5152916e18a2_3.office check_5152916e18a2_3.matter = .no :=
  missing_iff _ _
example : tests check_5152916e18a2_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第二十一条（节选）　城乡规划主管部门负责城乡规划编制单位的资质管理工作。
直接负责事项
-/
def check_5152916e18a2_21 : Rule := ⟨.direct, "城乡规划主管部门", "城乡规划编制单位的资质管理工作"⟩
theorem rule_5152916e18a2_21 (x : Record) :
    assess check_5152916e18a2_21 x = .missing ↔
      x.inScope check_5152916e18a2_21.office check_5152916e18a2_21.matter = .yes ∧
      allocation check_5152916e18a2_21 x = .yes ∧ x.performed check_5152916e18a2_21.office check_5152916e18a2_21.matter = .no :=
  missing_iff _ _
example : tests check_5152916e18a2_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第五条（节选）　市城市供热主管部门负责本市市区内的城市供热管理工作。
直接负责事项
-/
def check_50454684dd2d_5 : Rule := ⟨.direct, "市城市供热主管部门", "本市市区内的城市供热管理工作"⟩
theorem rule_50454684dd2d_5 (x : Record) :
    assess check_50454684dd2d_5 x = .missing ↔
      x.inScope check_50454684dd2d_5.office check_50454684dd2d_5.matter = .yes ∧
      allocation check_50454684dd2d_5 x = .yes ∧ x.performed check_50454684dd2d_5.office check_50454684dd2d_5.matter = .no :=
  missing_iff _ _
example : tests check_50454684dd2d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第四条（节选）　其他有关部门在各自职责范围内负责城市公共汽电车客运管理相关工作。
职责分工事项
-/
def check_73c706626289_4 : Rule := ⟨.allocated, "其他有关部门", "负责城市公共汽电车客运管理相关工作"⟩
theorem rule_73c706626289_4 (x : Record) :
    assess check_73c706626289_4 x = .missing ↔
      x.inScope check_73c706626289_4.office check_73c706626289_4.matter = .yes ∧
      allocation check_73c706626289_4 x = .yes ∧ x.performed check_73c706626289_4.office check_73c706626289_4.matter = .no :=
  missing_iff _ _
example : tests check_73c706626289_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第四条（节选）　长春市城市出租汽车管理办公室负责本市出租汽车管理工作。
直接负责事项
-/
def check_8fad988accee_4 : Rule := ⟨.direct, "长春市城市出租汽车管理办公室", "本市出租汽车管理工作"⟩
theorem rule_8fad988accee_4 (x : Record) :
    assess check_8fad988accee_4 x = .missing ↔
      x.inScope check_8fad988accee_4.office check_8fad988accee_4.matter = .yes ∧
      allocation check_8fad988accee_4 x = .yes ∧ x.performed check_8fad988accee_4.office check_8fad988accee_4.matter = .no :=
  missing_iff _ _
example : tests check_8fad988accee_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第七条（节选）　公安、工商、税务、物价、城建、技术监督、旅游等有关部门应当按照各自职责，依法做好出租汽车管理工作。
职责分工事项
-/
def check_8fad988accee_7 : Rule := ⟨.allocated, "公安、工商、税务、物价、城建、技术监督、旅游等有关部门", "依法做好出租汽车管理工作"⟩
theorem rule_8fad988accee_7 (x : Record) :
    assess check_8fad988accee_7 x = .missing ↔
      x.inScope check_8fad988accee_7.office check_8fad988accee_7.matter = .yes ∧
      allocation check_8fad988accee_7 x = .yes ∧ x.performed check_8fad988accee_7.office check_8fad988accee_7.matter = .no :=
  missing_iff _ _
example : tests check_8fad988accee_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第四条（节选）　有关部门应当按照各自职责，依法做好城建档案管理的相关工作。
职责分工事项
-/
def check_36271675561a_4 : Rule := ⟨.allocated, "有关部门", "依法做好城建档案管理的相关工作"⟩
theorem rule_36271675561a_4 (x : Record) :
    assess check_36271675561a_4 x = .missing ↔
      x.inScope check_36271675561a_4.office check_36271675561a_4.matter = .yes ∧
      allocation check_36271675561a_4 x = .yes ∧ x.performed check_36271675561a_4.office check_36271675561a_4.matter = .no :=
  missing_iff _ _
example : tests check_36271675561a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第四条（节选）　其他有关部门在各自职责范围内负责房地产交易管理相关工作。
职责分工事项
-/
def check_264a0976f5e9_4 : Rule := ⟨.allocated, "其他有关部门", "负责房地产交易管理相关工作"⟩
theorem rule_264a0976f5e9_4 (x : Record) :
    assess check_264a0976f5e9_4 x = .missing ↔
      x.inScope check_264a0976f5e9_4.office check_264a0976f5e9_4.matter = .yes ∧
      allocation check_264a0976f5e9_4 x = .yes ∧ x.performed check_264a0976f5e9_4.office check_264a0976f5e9_4.matter = .no :=
  missing_iff _ _
example : tests check_264a0976f5e9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第三条（节选）　市住房保障和房屋管理主管部门负责本市房地产开发经营活动的监督管理工作。
直接负责事项
-/
def check_f1305c0c50b3_3 : Rule := ⟨.direct, "市住房保障和房屋管理主管部门", "本市房地产开发经营活动的监督管理工作"⟩
theorem rule_f1305c0c50b3_3 (x : Record) :
    assess check_f1305c0c50b3_3 x = .missing ↔
      x.inScope check_f1305c0c50b3_3.office check_f1305c0c50b3_3.matter = .yes ∧
      allocation check_f1305c0c50b3_3 x = .yes ∧ x.performed check_f1305c0c50b3_3.office check_f1305c0c50b3_3.matter = .no :=
  missing_iff _ _
example : tests check_f1305c0c50b3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第六条（节选）　市住房保障和房屋管理主管部门负责本市二级资质初审工作。
直接负责事项
-/
def check_f1305c0c50b3_6 : Rule := ⟨.direct, "市住房保障和房屋管理主管部门", "本市二级资质初审工作"⟩
theorem rule_f1305c0c50b3_6 (x : Record) :
    assess check_f1305c0c50b3_6 x = .missing ↔
      x.inScope check_f1305c0c50b3_6.office check_f1305c0c50b3_6.matter = .yes ∧
      allocation check_f1305c0c50b3_6 x = .yes ∧ x.performed check_f1305c0c50b3_6.office check_f1305c0c50b3_6.matter = .no :=
  missing_iff _ _
example : tests check_f1305c0c50b3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第五条（节选）　城乡建设、规划和自然资源、财政、城市管理、应急管理、公安等有关部门应当按照各自职责，做好房屋安全管理相关工作。
职责分工事项
-/
def check_f9676546c285_5 : Rule := ⟨.allocated, "城乡建设、规划和自然资源、财政、城市管理、应急管理、公安等有关部门", "做好房屋安全管理相关工作"⟩
theorem rule_f9676546c285_5 (x : Record) :
    assess check_f9676546c285_5 x = .missing ↔
      x.inScope check_f9676546c285_5.office check_f9676546c285_5.matter = .yes ∧
      allocation check_f9676546c285_5 x = .yes ∧ x.performed check_f9676546c285_5.office check_f9676546c285_5.matter = .no :=
  missing_iff _ _
example : tests check_f9676546c285_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第四条（节选）　市绿化主管部门负责本市城市绿化的管理工作。
直接负责事项
-/
def check_6bf7c35e6774_4 : Rule := ⟨.direct, "市绿化主管部门", "本市城市绿化的管理工作"⟩
theorem rule_6bf7c35e6774_4 (x : Record) :
    assess check_6bf7c35e6774_4 x = .missing ↔
      x.inScope check_6bf7c35e6774_4.office check_6bf7c35e6774_4.matter = .yes ∧
      allocation check_6bf7c35e6774_4 x = .yes ∧ x.performed check_6bf7c35e6774_4.office check_6bf7c35e6774_4.matter = .no :=
  missing_iff _ _
example : tests check_6bf7c35e6774_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第七条（节选）　市人民政府各有关部门应当按照各自职责分工，配合节约用水行政主管部门做好城市节约用水管理工作。
职责分工事项
-/
def check_fcab172d4a99_7 : Rule := ⟨.allocated, "市人民政府各有关部门", "配合节约用水行政主管部门做好城市节约用水管理工作"⟩
theorem rule_fcab172d4a99_7 (x : Record) :
    assess check_fcab172d4a99_7 x = .missing ↔
      x.inScope check_fcab172d4a99_7.office check_fcab172d4a99_7.matter = .yes ∧
      allocation check_fcab172d4a99_7 x = .yes ∧ x.performed check_fcab172d4a99_7.office check_fcab172d4a99_7.matter = .no :=
  missing_iff _ _
example : tests check_fcab172d4a99_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第五条（节选）　市、县（市）区人民政府有关部门在各自职责范围内做好妇女权益保障工作。
职责分工事项
-/
def check_9f45e7c83c59_5 : Rule := ⟨.allocated, "市、县（市）区人民政府有关部门", "做好妇女权益保障工作"⟩
theorem rule_9f45e7c83c59_5 (x : Record) :
    assess check_9f45e7c83c59_5 x = .missing ↔
      x.inScope check_9f45e7c83c59_5.office check_9f45e7c83c59_5.matter = .yes ∧
      allocation check_9f45e7c83c59_5 x = .yes ∧ x.performed check_9f45e7c83c59_5.office check_9f45e7c83c59_5.matter = .no :=
  missing_iff _ _
example : tests check_9f45e7c83c59_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第五条（节选）　其他有关部门按照各自职责，依法做好出租汽车管理相关工作。
职责分工事项
-/
def check_b03e8c085231_5 : Rule := ⟨.allocated, "其他有关部门", "依法做好出租汽车管理相关工作"⟩
theorem rule_b03e8c085231_5 (x : Record) :
    assess check_b03e8c085231_5 x = .missing ↔
      x.inScope check_b03e8c085231_5.office check_b03e8c085231_5.matter = .yes ∧
      allocation check_b03e8c085231_5 x = .yes ∧ x.performed check_b03e8c085231_5.office check_b03e8c085231_5.matter = .no :=
  missing_iff _ _
example : tests check_b03e8c085231_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第六条（节选）　市市容和环境卫生主管部门负责本市行政区域内的市容和环境卫生管理工作。
直接负责事项
-/
def check_19bd959a2791_6 : Rule := ⟨.direct, "市市容和环境卫生主管部门", "本市行政区域内的市容和环境卫生管理工作"⟩
theorem rule_19bd959a2791_6 (x : Record) :
    assess check_19bd959a2791_6 x = .missing ↔
      x.inScope check_19bd959a2791_6.office check_19bd959a2791_6.matter = .yes ∧
      allocation check_19bd959a2791_6 x = .yes ∧ x.performed check_19bd959a2791_6.office check_19bd959a2791_6.matter = .no :=
  missing_iff _ _
example : tests check_19bd959a2791_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第四条（节选）　市市政设施主管部门负责本市市政设施的管理工作。
直接负责事项
-/
def check_232aed0c9b24_4 : Rule := ⟨.direct, "市市政设施主管部门", "本市市政设施的管理工作"⟩
theorem rule_232aed0c9b24_4 (x : Record) :
    assess check_232aed0c9b24_4 x = .missing ↔
      x.inScope check_232aed0c9b24_4.office check_232aed0c9b24_4.matter = .yes ∧
      allocation check_232aed0c9b24_4 x = .yes ∧ x.performed check_232aed0c9b24_4.office check_232aed0c9b24_4.matter = .no :=
  missing_iff _ _
example : tests check_232aed0c9b24_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第四条（节选）　市、县（市）房地产行政主管部门负责本行政区内房屋登记工作。
直接负责事项
-/
def check_d00e61dcbfa1_4 : Rule := ⟨.direct, "市、县（市）房地产行政主管部门", "本行政区内房屋登记工作"⟩
theorem rule_d00e61dcbfa1_4 (x : Record) :
    assess check_d00e61dcbfa1_4 x = .missing ↔
      x.inScope check_d00e61dcbfa1_4.office check_d00e61dcbfa1_4.matter = .yes ∧
      allocation check_d00e61dcbfa1_4 x = .yes ∧ x.performed check_d00e61dcbfa1_4.office check_d00e61dcbfa1_4.matter = .no :=
  missing_iff _ _
example : tests check_d00e61dcbfa1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第四条（节选）　市散装水泥主管部门负责本行政区域内散装水泥和预拌混凝土、预拌砂浆的监督管理工作。
直接负责事项
-/
def check_5123af847c24_4 : Rule := ⟨.direct, "市散装水泥主管部门", "本行政区域内散装水泥和预拌混凝土、预拌砂浆的监督管理工作"⟩
theorem rule_5123af847c24_4 (x : Record) :
    assess check_5123af847c24_4 x = .missing ↔
      x.inScope check_5123af847c24_4.office check_5123af847c24_4.matter = .yes ∧
      allocation check_5123af847c24_4 x = .yes ∧ x.performed check_5123af847c24_4.office check_5123af847c24_4.matter = .no :=
  missing_iff _ _
example : tests check_5123af847c24_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第四条（节选）　市、县（市）人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_5308d29a92f2_4 : Rule := ⟨.direct, "市、县（市）人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_5308d29a92f2_4 (x : Record) :
    assess check_5308d29a92f2_4 x = .missing ↔
      x.inScope check_5308d29a92f2_4.office check_5308d29a92f2_4.matter = .yes ∧
      allocation check_5308d29a92f2_4 x = .yes ∧ x.performed check_5308d29a92f2_4.office check_5308d29a92f2_4.matter = .no :=
  missing_iff _ _
example : tests check_5308d29a92f2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第六条（节选）　旅游主管部门负责本行政区域内旅游业的统筹协调、综合指导、公共服务和监督管理等工作。
直接负责事项
-/
def check_a355a167776d_6 : Rule := ⟨.direct, "旅游主管部门", "本行政区域内旅游业的统筹协调、综合指导、公共服务和监督管理等工作"⟩
theorem rule_a355a167776d_6 (x : Record) :
    assess check_a355a167776d_6 x = .missing ↔
      x.inScope check_a355a167776d_6.office check_a355a167776d_6.matter = .yes ∧
      allocation check_a355a167776d_6 x = .yes ∧ x.performed check_a355a167776d_6.office check_a355a167776d_6.matter = .no :=
  missing_iff _ _
example : tests check_a355a167776d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第十条（节选）　市档案行政管理部门负责成立由相关专业具有高级技术职务人员参加的长春市档案鉴定委员会。
直接负责事项
-/
def check_7edb59493f97_10 : Rule := ⟨.direct, "市档案行政管理部门", "成立由相关专业具有高级技术职务人员参加的长春市档案鉴定委员会"⟩
theorem rule_7edb59493f97_10 (x : Record) :
    assess check_7edb59493f97_10 x = .missing ↔
      x.inScope check_7edb59493f97_10.office check_7edb59493f97_10.matter = .yes ∧
      allocation check_7edb59493f97_10 x = .yes ∧ x.performed check_7edb59493f97_10.office check_7edb59493f97_10.matter = .no :=
  missing_iff _ _
example : tests check_7edb59493f97_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第六条（节选）　市人民政府林业行政主管部门负责全市的森林资源管理工作。
直接负责事项
-/
def check_08b28a7c83e7_6 : Rule := ⟨.direct, "市人民政府林业行政主管部门", "全市的森林资源管理工作"⟩
theorem rule_08b28a7c83e7_6 (x : Record) :
    assess check_08b28a7c83e7_6 x = .missing ↔
      x.inScope check_08b28a7c83e7_6.office check_08b28a7c83e7_6.matter = .yes ∧
      allocation check_08b28a7c83e7_6 x = .yes ∧ x.performed check_08b28a7c83e7_6.office check_08b28a7c83e7_6.matter = .no :=
  missing_iff _ _
example : tests check_08b28a7c83e7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第四条（节选）　市、县（市）、双阳区、九台区人民政府水土保持主管部门负责本辖区水土保持工作。
直接负责事项
-/
def check_1bdda1a1df97_4 : Rule := ⟨.direct, "市、县（市）、双阳区、九台区人民政府水土保持主管部门", "本辖区水土保持工作"⟩
theorem rule_1bdda1a1df97_4 (x : Record) :
    assess check_1bdda1a1df97_4 x = .missing ↔
      x.inScope check_1bdda1a1df97_4.office check_1bdda1a1df97_4.matter = .yes ∧
      allocation check_1bdda1a1df97_4 x = .yes ∧ x.performed check_1bdda1a1df97_4.office check_1bdda1a1df97_4.matter = .no :=
  missing_iff _ _
example : tests check_1bdda1a1df97_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第七条（节选）　其他有关部门应当按照各自职责，做好水资源开发、利用、节约和保护工作。
职责分工事项
-/
def check_16ca5008cc00_7 : Rule := ⟨.allocated, "其他有关部门", "做好水资源开发、利用、节约和保护工作"⟩
theorem rule_16ca5008cc00_7 (x : Record) :
    assess check_16ca5008cc00_7 x = .missing ↔
      x.inScope check_16ca5008cc00_7.office check_16ca5008cc00_7.matter = .yes ∧
      allocation check_16ca5008cc00_7 x = .yes ∧ x.performed check_16ca5008cc00_7.office check_16ca5008cc00_7.matter = .no :=
  missing_iff _ _
example : tests check_16ca5008cc00_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第五条（节选）　市、县级人民政府自然资源主管部门负责本行政区域内永久基本农田的划定、监督等保护工作的统一管理。
直接负责事项
-/
def check_ed6aa9107147_5 : Rule := ⟨.direct, "市、县级人民政府自然资源主管部门", "本行政区域内永久基本农田的划定、监督等保护工作的统一管理"⟩
theorem rule_ed6aa9107147_5 (x : Record) :
    assess check_ed6aa9107147_5 x = .missing ↔
      x.inScope check_ed6aa9107147_5.office check_ed6aa9107147_5.matter = .yes ∧
      allocation check_ed6aa9107147_5 x = .yes ∧ x.performed check_ed6aa9107147_5.office check_ed6aa9107147_5.matter = .no :=
  missing_iff _ _
example : tests check_ed6aa9107147_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第五条（节选）　建设主管部门负责海绵城市专项规划编制实施、年度目标任务制定、综合协调、技术指导、监督检查等工作。
直接负责事项
-/
def check_8538a111b5d9_5 : Rule := ⟨.direct, "建设主管部门", "海绵城市专项规划编制实施、年度目标任务制定、综合协调、技术指导、监督检查等工作"⟩
theorem rule_8538a111b5d9_5 (x : Record) :
    assess check_8538a111b5d9_5 x = .missing ↔
      x.inScope check_8538a111b5d9_5.office check_8538a111b5d9_5.matter = .yes ∧
      allocation check_8538a111b5d9_5 x = .yes ∧ x.performed check_8538a111b5d9_5.office check_8538a111b5d9_5.matter = .no :=
  missing_iff _ _
example : tests check_8538a111b5d9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文节选
第二条（节选）　市公安部门负责燃放烟花爆竹的公共安全管理。
直接负责事项
-/
def check_6ec4b6f58f1c_2 : Rule := ⟨.direct, "市公安部门", "燃放烟花爆竹的公共安全管理"⟩
theorem rule_6ec4b6f58f1c_2 (x : Record) :
    assess check_6ec4b6f58f1c_2 x = .missing ↔
      x.inScope check_6ec4b6f58f1c_2.office check_6ec4b6f58f1c_2.matter = .yes ∧
      allocation check_6ec4b6f58f1c_2 x = .yes ∧ x.performed check_6ec4b6f58f1c_2.office check_6ec4b6f58f1c_2.matter = .no :=
  missing_iff _ _
example : tests check_6ec4b6f58f1c_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五条（节选）　市燃气主管部门负责本市燃气管理工作。
直接负责事项
-/
def check_efdbfeede6b7_5 : Rule := ⟨.direct, "市燃气主管部门", "本市燃气管理工作"⟩
theorem rule_efdbfeede6b7_5 (x : Record) :
    assess check_efdbfeede6b7_5 x = .missing ↔
      x.inScope check_efdbfeede6b7_5.office check_efdbfeede6b7_5.matter = .yes ∧
      allocation check_efdbfeede6b7_5 x = .yes ∧ x.performed check_efdbfeede6b7_5.office check_efdbfeede6b7_5.matter = .no :=
  missing_iff _ _
example : tests check_efdbfeede6b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第六条（节选）　市城市管理主管部门负责本市生活垃圾分类管理工作。
直接负责事项
-/
def check_37a5d2476fb6_6 : Rule := ⟨.direct, "市城市管理主管部门", "本市生活垃圾分类管理工作"⟩
theorem rule_37a5d2476fb6_6 (x : Record) :
    assess check_37a5d2476fb6_6 x = .missing ↔
      x.inScope check_37a5d2476fb6_6.office check_37a5d2476fb6_6.matter = .yes ∧
      allocation check_37a5d2476fb6_6 x = .yes ∧ x.performed check_37a5d2476fb6_6.office check_37a5d2476fb6_6.matter = .no :=
  missing_iff _ _
example : tests check_37a5d2476fb6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第四条（节选）　市、县（市）区建设主管部门负责对建筑物中电梯规格、数量配置的设计审查以及电梯井道、机房、底坑、监控用房等建筑质量的监督管理；
直接负责事项
-/
def check_e17ad2032e30_4 : Rule := ⟨.direct, "市、县（市）区建设主管部门", "对建筑物中电梯规格、数量配置的设计审查以及电梯井道、机房、底坑、监控用房等建筑质量的监督管理"⟩
theorem rule_e17ad2032e30_4 (x : Record) :
    assess check_e17ad2032e30_4 x = .missing ↔
      x.inScope check_e17ad2032e30_4.office check_e17ad2032e30_4.matter = .yes ∧
      allocation check_e17ad2032e30_4 x = .yes ∧ x.performed check_e17ad2032e30_4.office check_e17ad2032e30_4.matter = .no :=
  missing_iff _ _
example : tests check_e17ad2032e30_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第五条（节选）　农业农村、林业和园林部门按照各自职责负责植物新品种保护与促进的具体工作。
职责分工事项
-/
def check_1aab154be14b_5 : Rule := ⟨.allocated, "农业农村、林业和园林部门", "负责植物新品种保护与促进的具体工作"⟩
theorem rule_1aab154be14b_5 (x : Record) :
    assess check_1aab154be14b_5 x = .missing ↔
      x.inScope check_1aab154be14b_5.office check_1aab154be14b_5.matter = .yes ∧
      allocation check_1aab154be14b_5 x = .yes ∧ x.performed check_1aab154be14b_5.office check_1aab154be14b_5.matter = .no :=
  missing_iff _ _
example : tests check_1aab154be14b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第六条（节选）　其他有关部门在各自职责范围内负责社会急救医疗相关工作。
职责分工事项
-/
def check_ce4d30c74586_6 : Rule := ⟨.allocated, "其他有关部门", "负责社会急救医疗相关工作"⟩
theorem rule_ce4d30c74586_6 (x : Record) :
    assess check_ce4d30c74586_6 x = .missing ↔
      x.inScope check_ce4d30c74586_6.office check_ce4d30c74586_6.matter = .yes ∧
      allocation check_ce4d30c74586_6 x = .yes ∧ x.performed check_ce4d30c74586_6.office check_ce4d30c74586_6.matter = .no :=
  missing_iff _ _
example : tests check_ce4d30c74586_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六条（节选）　市、县（市）区科技主管部门负责本行政区域内科技创新工作的宏观管理、统筹协调、服务保障和监督管理。
直接负责事项
-/
def check_61cff7ee9619_6 : Rule := ⟨.direct, "市、县（市）区科技主管部门", "本行政区域内科技创新工作的宏观管理、统筹协调、服务保障和监督管理"⟩
theorem rule_61cff7ee9619_6 (x : Record) :
    assess check_61cff7ee9619_6 x = .missing ↔
      x.inScope check_61cff7ee9619_6.office check_61cff7ee9619_6.matter = .yes ∧
      allocation check_61cff7ee9619_6 x = .yes ∧ x.performed check_61cff7ee9619_6.office check_61cff7ee9619_6.matter = .no :=
  missing_iff _ _
example : tests check_61cff7ee9619_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第四条（节选）　发展和改革、工业和信息化、建设、房屋管理、市场监督管理、税务、商务、审计等有关部门应当按照各自的职责，做好统计相关工作。
职责分工事项
-/
def check_b878de13e74a_4 : Rule := ⟨.allocated, "发展和改革、工业和信息化、建设、房屋管理、市场监督管理、税务、商务、审计等有关部门", "做好统计相关工作"⟩
theorem rule_b878de13e74a_4 (x : Record) :
    assess check_b878de13e74a_4 x = .missing ↔
      x.inScope check_b878de13e74a_4.office check_b878de13e74a_4.matter = .yes ∧
      allocation check_b878de13e74a_4 x = .yes ∧ x.performed check_b878de13e74a_4.office check_b878de13e74a_4.matter = .no :=
  missing_iff _ _
example : tests check_b878de13e74a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第五条（节选）　市、县（市）区畜牧业主管部门负责畜禽屠宰以及肉品进入市场和加工企业前生产、贮存、运输的监督管理。
直接负责事项
-/
def check_d77b6c85b624_5 : Rule := ⟨.direct, "市、县（市）区畜牧业主管部门", "畜禽屠宰以及肉品进入市场和加工企业前生产、贮存、运输的监督管理"⟩
theorem rule_d77b6c85b624_5 (x : Record) :
    assess check_d77b6c85b624_5 x = .missing ↔
      x.inScope check_d77b6c85b624_5.office check_d77b6c85b624_5.matter = .yes ∧
      allocation check_d77b6c85b624_5 x = .yes ∧ x.performed check_d77b6c85b624_5.office check_d77b6c85b624_5.matter = .no :=
  missing_iff _ _
example : tests check_d77b6c85b624_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第四条（节选）　市、县（市）、区人民政府相关部门应当根据各自职责，做好节能管理服务工作。
职责分工事项
-/
def check_a3affde58831_4 : Rule := ⟨.allocated, "市、县（市）、区人民政府相关部门", "做好节能管理服务工作"⟩
theorem rule_a3affde58831_4 (x : Record) :
    assess check_a3affde58831_4 x = .missing ↔
      x.inScope check_a3affde58831_4.office check_a3affde58831_4.matter = .yes ∧
      allocation check_a3affde58831_4 x = .yes ∧ x.performed check_a3affde58831_4.office check_a3affde58831_4.matter = .no :=
  missing_iff _ _
example : tests check_a3affde58831_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第九条（节选）　有关职能部门应当按照各自职责，加强对街道办事处工作的业务指导。
职责分工事项
-/
def check_f05c7bb461dc_9 : Rule := ⟨.allocated, "有关职能部门", "加强对街道办事处工作的业务指导"⟩
theorem rule_f05c7bb461dc_9 (x : Record) :
    assess check_f05c7bb461dc_9 x = .missing ↔
      x.inScope check_f05c7bb461dc_9.office check_f05c7bb461dc_9.matter = .yes ∧
      allocation check_f05c7bb461dc_9 x = .yes ∧ x.performed check_f05c7bb461dc_9.office check_f05c7bb461dc_9.matter = .no :=
  missing_iff _ _
example : tests check_f05c7bb461dc_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第四条（节选）　公主岭市生态环境部门负责流域保护具体监督管理工作。
直接负责事项
-/
def check_a5f58f2ad871_4 : Rule := ⟨.direct, "公主岭市生态环境部门", "流域保护具体监督管理工作"⟩
theorem rule_a5f58f2ad871_4 (x : Record) :
    assess check_a5f58f2ad871_4 x = .missing ↔
      x.inScope check_a5f58f2ad871_4.office check_a5f58f2ad871_4.matter = .yes ∧
      allocation check_a5f58f2ad871_4 x = .yes ∧ x.performed check_a5f58f2ad871_4.office check_a5f58f2ad871_4.matter = .no :=
  missing_iff _ _
example : tests check_a5f58f2ad871_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第三条（节选）　市邮政管理部门负责本市行政区域内邮政普遍服务和邮政市场的监督管理工作。
直接负责事项
-/
def check_ecc38452e79c_3 : Rule := ⟨.direct, "市邮政管理部门", "本市行政区域内邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_ecc38452e79c_3 (x : Record) :
    assess check_ecc38452e79c_3 x = .missing ↔
      x.inScope check_ecc38452e79c_3.office check_ecc38452e79c_3.matter = .yes ∧
      allocation check_ecc38452e79c_3 x = .yes ∧ x.performed check_ecc38452e79c_3.office check_ecc38452e79c_3.matter = .no :=
  missing_iff _ _
example : tests check_ecc38452e79c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第五条（节选）　市邮政管理部门负责本市行政区域内邮政业发展规划的编制、发布等工作。
直接负责事项
-/
def check_ecc38452e79c_5 : Rule := ⟨.direct, "市邮政管理部门", "本市行政区域内邮政业发展规划的编制、发布等工作"⟩
theorem rule_ecc38452e79c_5 (x : Record) :
    assess check_ecc38452e79c_5 x = .missing ↔
      x.inScope check_ecc38452e79c_5.office check_ecc38452e79c_5.matter = .yes ∧
      allocation check_ecc38452e79c_5 x = .yes ∧ x.performed check_ecc38452e79c_5.office check_ecc38452e79c_5.matter = .no :=
  missing_iff _ _
example : tests check_ecc38452e79c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第七条（节选）　海关、交通运输、卫生健康、城市管理、公安等有关部门应当按照各自职责，做好野生动物保护管理工作。
职责分工事项
-/
def check_0c94c44f86b9_7 : Rule := ⟨.allocated, "海关、交通运输、卫生健康、城市管理、公安等有关部门", "做好野生动物保护管理工作"⟩
theorem rule_0c94c44f86b9_7 (x : Record) :
    assess check_0c94c44f86b9_7 x = .missing ↔
      x.inScope check_0c94c44f86b9_7.office check_0c94c44f86b9_7.matter = .yes ∧
      allocation check_0c94c44f86b9_7 x = .yes ∧ x.performed check_0c94c44f86b9_7.office check_0c94c44f86b9_7.matter = .no :=
  missing_iff _ _
example : tests check_0c94c44f86b9_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第三条（节选）　市人民政府负责市级预算的编制和执行。
直接负责事项
-/
def check_977e3322a93b_3 : Rule := ⟨.direct, "市人民政府", "市级预算的编制和执行"⟩
theorem rule_977e3322a93b_3 (x : Record) :
    assess check_977e3322a93b_3 x = .missing ↔
      x.inScope check_977e3322a93b_3.office check_977e3322a93b_3.matter = .yes ∧
      allocation check_977e3322a93b_3 x = .yes ∧ x.performed check_977e3322a93b_3.office check_977e3322a93b_3.matter = .no :=
  missing_iff _ _
example : tests check_977e3322a93b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第六条（节选）　市、县（市）区人民政府妇女儿童工作委员会负责组织、协调、指导、督促预防和制止家庭暴力工作。
直接负责事项
-/
def check_b285b05dbf89_6 : Rule := ⟨.direct, "市、县（市）区人民政府妇女儿童工作委员会", "组织、协调、指导、督促预防和制止家庭暴力工作"⟩
theorem rule_b285b05dbf89_6 (x : Record) :
    assess check_b285b05dbf89_6 x = .missing ↔
      x.inScope check_b285b05dbf89_6.office check_b285b05dbf89_6.matter = .yes ∧
      allocation check_b285b05dbf89_6 x = .yes ∧ x.performed check_b285b05dbf89_6.office check_b285b05dbf89_6.matter = .no :=
  missing_iff _ _
example : tests check_b285b05dbf89_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第六条（节选）　市、县（市）区生态环境部门负责饮用水水源水污染防治的统一监督管理工作；
直接负责事项
-/
def check_5c11ad1a5271_6 : Rule := ⟨.direct, "市、县（市）区生态环境部门", "饮用水水源水污染防治的统一监督管理工作"⟩
theorem rule_5c11ad1a5271_6 (x : Record) :
    assess check_5c11ad1a5271_6 x = .missing ↔
      x.inScope check_5c11ad1a5271_6.office check_5c11ad1a5271_6.matter = .yes ∧
      allocation check_5c11ad1a5271_6 x = .yes ∧ x.performed check_5c11ad1a5271_6.office check_5c11ad1a5271_6.matter = .no :=
  missing_iff _ _
example : tests check_5c11ad1a5271_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第二十九条（节选）　市、县（市）区卫生健康、生态环境等部门应当按照各自职责监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况。
职责分工事项
-/
def check_5c11ad1a5271_29 : Rule := ⟨.allocated, "市、县（市）区卫生健康、生态环境等部门", "监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况"⟩
theorem rule_5c11ad1a5271_29 (x : Record) :
    assess check_5c11ad1a5271_29 x = .missing ↔
      x.inScope check_5c11ad1a5271_29.office check_5c11ad1a5271_29.matter = .yes ∧
      allocation check_5c11ad1a5271_29 x = .yes ∧ x.performed check_5c11ad1a5271_29.office check_5c11ad1a5271_29.matter = .no :=
  missing_iff _ _
example : tests check_5c11ad1a5271_29 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
