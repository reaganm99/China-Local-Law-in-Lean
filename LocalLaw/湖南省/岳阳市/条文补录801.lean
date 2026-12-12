import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第三条（节选）　区人民政府负责本辖区内历史文化名城的保护和监督管理工作。
直接负责事项
-/
def check_6327cbbf263b_3 : Rule := ⟨.direct, "区人民政府", "本辖区内历史文化名城的保护和监督管理工作"⟩
theorem rule_6327cbbf263b_3 (x : Record) :
    assess check_6327cbbf263b_3 x = .missing ↔
      x.inScope check_6327cbbf263b_3.office check_6327cbbf263b_3.matter = .yes ∧
      allocation check_6327cbbf263b_3 x = .yes ∧ x.performed check_6327cbbf263b_3.office check_6327cbbf263b_3.matter = .no :=
  missing_iff _ _
example : tests check_6327cbbf263b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第四条（节选）　市、区住房和城乡建设部门负责历史文化名城保护范围内的历史建筑修缮与使用安全的监督管理工作。
直接负责事项
-/
def check_6327cbbf263b_4 : Rule := ⟨.direct, "市、区住房和城乡建设部门", "历史文化名城保护范围内的历史建筑修缮与使用安全的监督管理工作"⟩
theorem rule_6327cbbf263b_4 (x : Record) :
    assess check_6327cbbf263b_4 x = .missing ↔
      x.inScope check_6327cbbf263b_4.office check_6327cbbf263b_4.matter = .yes ∧
      allocation check_6327cbbf263b_4 x = .yes ∧ x.performed check_6327cbbf263b_4.office check_6327cbbf263b_4.matter = .no :=
  missing_iff _ _
example : tests check_6327cbbf263b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第十三条（节选）　其他相关职能部门按照各自职责做好保护区的管理工作。
职责分工事项
-/
def check_6c24c17b7428_13 : Rule := ⟨.allocated, "其他相关职能部门", "做好保护区的管理工作"⟩
theorem rule_6c24c17b7428_13 (x : Record) :
    assess check_6c24c17b7428_13 x = .missing ↔
      x.inScope check_6c24c17b7428_13.office check_6c24c17b7428_13.matter = .yes ∧
      allocation check_6c24c17b7428_13 x = .yes ∧ x.performed check_6c24c17b7428_13.office check_6c24c17b7428_13.matter = .no :=
  missing_iff _ _
example : tests check_6c24c17b7428_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文节选
第三条（节选）　住房和城乡建设部门负责本行政区域住宅物业管理活动的监督管理和指导工作。
直接负责事项
-/
def check_a526aa6d5d14_3 : Rule := ⟨.direct, "住房和城乡建设部门", "本行政区域住宅物业管理活动的监督管理和指导工作"⟩
theorem rule_a526aa6d5d14_3 (x : Record) :
    assess check_a526aa6d5d14_3 x = .missing ↔
      x.inScope check_a526aa6d5d14_3.office check_a526aa6d5d14_3.matter = .yes ∧
      allocation check_a526aa6d5d14_3 x = .yes ∧ x.performed check_a526aa6d5d14_3.office check_a526aa6d5d14_3.matter = .no :=
  missing_iff _ _
example : tests check_a526aa6d5d14_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第四条（节选）　市、县（市、区）人民政府负责组织领导本行政区域内村民住房建设管理工作。
直接负责事项
-/
def check_381442d90b91_4 : Rule := ⟨.direct, "市、县（市、区）人民政府", "组织领导本行政区域内村民住房建设管理工作"⟩
theorem rule_381442d90b91_4 (x : Record) :
    assess check_381442d90b91_4 x = .missing ↔
      x.inScope check_381442d90b91_4.office check_381442d90b91_4.matter = .yes ∧
      allocation check_381442d90b91_4 x = .yes ∧ x.performed check_381442d90b91_4.office check_381442d90b91_4.matter = .no :=
  missing_iff _ _
example : tests check_381442d90b91_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第五条（节选）　住房和城乡建设部门负责地下管线统筹建设、档案管理、信息动态更新、工程年度建设计划编制等工作。
直接负责事项
-/
def check_3e4fb5724ef6_5 : Rule := ⟨.direct, "住房和城乡建设部门", "地下管线统筹建设、档案管理、信息动态更新、工程年度建设计划编制等工作"⟩
theorem rule_3e4fb5724ef6_5 (x : Record) :
    assess check_3e4fb5724ef6_5 x = .missing ↔
      x.inScope check_3e4fb5724ef6_5.office check_3e4fb5724ef6_5.matter = .yes ∧
      allocation check_3e4fb5724ef6_5 x = .yes ∧ x.performed check_3e4fb5724ef6_5.office check_3e4fb5724ef6_5.matter = .no :=
  missing_iff _ _
example : tests check_3e4fb5724ef6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第六条（节选）　市自然资源和规划部门负责山体水体保护规划的编制和管理工作。
直接负责事项
-/
def check_0a46cba3cfdc_6 : Rule := ⟨.direct, "市自然资源和规划部门", "山体水体保护规划的编制和管理工作"⟩
theorem rule_0a46cba3cfdc_6 (x : Record) :
    assess check_0a46cba3cfdc_6 x = .missing ↔
      x.inScope check_0a46cba3cfdc_6.office check_0a46cba3cfdc_6.matter = .yes ∧
      allocation check_0a46cba3cfdc_6 x = .yes ∧ x.performed check_0a46cba3cfdc_6.office check_0a46cba3cfdc_6.matter = .no :=
  missing_iff _ _
example : tests check_0a46cba3cfdc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第四条（节选）　住房和城乡建设主管部门负责房屋建筑工程、建构筑物拆除工程、市政基础设施建设工程、装饰装修工程和预拌混凝土、预拌砂浆生产等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_0aa6eda68f80_4 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋建筑工程、建构筑物拆除工程、市政基础设施建设工程、装饰装修工程和预拌混凝土、预拌砂浆生产等扬尘污染防治的监督管理工作"⟩
theorem rule_0aa6eda68f80_4 (x : Record) :
    assess check_0aa6eda68f80_4 x = .missing ↔
      x.inScope check_0aa6eda68f80_4.office check_0aa6eda68f80_4.matter = .yes ∧
      allocation check_0aa6eda68f80_4 x = .yes ∧ x.performed check_0aa6eda68f80_4.office check_0aa6eda68f80_4.matter = .no :=
  missing_iff _ _
example : tests check_0aa6eda68f80_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第五条（节选）　发展改革、自然资源和规划、住房和城乡建设、人民防空等主管部门按照各自职责，负责机动车停车管理相关工作。
职责分工事项
-/
def check_32942594e3c1_5 : Rule := ⟨.allocated, "发展改革、自然资源和规划、住房和城乡建设、人民防空等主管部门", "负责机动车停车管理相关工作"⟩
theorem rule_32942594e3c1_5 (x : Record) :
    assess check_32942594e3c1_5 x = .missing ↔
      x.inScope check_32942594e3c1_5.office check_32942594e3c1_5.matter = .yes ∧
      allocation check_32942594e3c1_5 x = .yes ∧ x.performed check_32942594e3c1_5.office check_32942594e3c1_5.matter = .no :=
  missing_iff _ _
example : tests check_32942594e3c1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第四条（节选）　市水行政主管部门负责铁山水库水资源监督管理工作；
直接负责事项
-/
def check_827314f744c9_4 : Rule := ⟨.direct, "市水行政主管部门", "铁山水库水资源监督管理工作"⟩
theorem rule_827314f744c9_4 (x : Record) :
    assess check_827314f744c9_4 x = .missing ↔
      x.inScope check_827314f744c9_4.office check_827314f744c9_4.matter = .yes ∧
      allocation check_827314f744c9_4 x = .yes ∧ x.performed check_827314f744c9_4.office check_827314f744c9_4.matter = .no :=
  missing_iff _ _
example : tests check_827314f744c9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第六条（节选）　铁山水库饮用水水源地乡（镇）人民政府负责本辖区内日常巡查、污染源排查等日常监管工作；
直接负责事项
-/
def check_827314f744c9_6 : Rule := ⟨.direct, "铁山水库饮用水水源地乡（镇）人民政府", "本辖区内日常巡查、污染源排查等日常监管工作"⟩
theorem rule_827314f744c9_6 (x : Record) :
    assess check_827314f744c9_6 x = .missing ↔
      x.inScope check_827314f744c9_6.office check_827314f744c9_6.matter = .yes ∧
      allocation check_827314f744c9_6 x = .yes ∧ x.performed check_827314f744c9_6.office check_827314f744c9_6.matter = .no :=
  missing_iff _ _
example : tests check_827314f744c9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
