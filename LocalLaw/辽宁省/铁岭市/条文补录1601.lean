import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第十条（节选）　市、县（市、区）、乡（镇）人民政府和街道办事处，应当制定相关激励措施，
制定文件
-/
def check_50c6c4896d6c_10 : Rule := ⟨.formulate, "市、县（市、区）、乡（镇）人民政府和街道办事处，", "相关激励措施"⟩
theorem rule_50c6c4896d6c_10 (e : Evidence) :
    review check_50c6c4896d6c_10 e = .missing ↔ gap check_50c6c4896d6c_10 e :=
  gap_iff check_50c6c4896d6c_10 e
example : tests check_50c6c4896d6c_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_833ce8ac83b0_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市市容和环境卫生事业"⟩
theorem rule_833ce8ac83b0_4 (e : Evidence) :
    review check_833ce8ac83b0_4 e = .missing ↔ gap check_833ce8ac83b0_4 e :=
  gap_iff check_833ce8ac83b0_4 e
example : tests check_833ce8ac83b0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立停车管理违法行为投诉举报受理平台，
建立或设立事项
-/
def check_b2fa615ae99b_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "停车管理违法行为投诉举报受理平台"⟩
theorem rule_b2fa615ae99b_6 (e : Evidence) :
    review check_b2fa615ae99b_6 e = .missing ↔ gap check_b2fa615ae99b_6 e :=
  gap_iff check_b2fa615ae99b_6 e
example : tests check_b2fa615ae99b_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第二十三条（节选）　公安机关交通管理部门应当制定活动举办场所及其周边区域的机动车疏导方案，
制定文件
-/
def check_b2fa615ae99b_23 : Rule := ⟨.formulate, "公安机关交通管理部门", "活动举办场所及其周边区域的机动车疏导方案"⟩
theorem rule_b2fa615ae99b_23 (e : Evidence) :
    review check_b2fa615ae99b_23 e = .missing ↔ gap check_b2fa615ae99b_23 e :=
  gap_iff check_b2fa615ae99b_23 e
example : tests check_b2fa615ae99b_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第二十五条（节选）　精神文明建设办事机构，应当将文明行为促进工作纳入文明城市动态管理考核和文明单位评选内容，
纳入或列入事项
-/
def check_e609d94b809c_25 : Rule := ⟨.includeIn "文明城市动态管理考核和文明单位评选内容", "精神文明建设办事机构，", "文明行为促进工作"⟩
theorem rule_e609d94b809c_25 (e : Evidence) :
    review check_e609d94b809c_25 e = .missing ↔ gap check_e609d94b809c_25 e :=
  gap_iff check_e609d94b809c_25 e
example : tests check_e609d94b809c_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第二十六条（节选）　县（市、区）自然资源等部门应当建立新能源项目用地审查协调联动机制，
建立或设立事项
-/
def check_4799a4c8793f_26 : Rule := ⟨.establish, "县（市、区）自然资源等部门", "新能源项目用地审查协调联动机制"⟩
theorem rule_4799a4c8793f_26 (e : Evidence) :
    review check_4799a4c8793f_26 e = .missing ↔ gap check_4799a4c8793f_26 e :=
  gap_iff check_4799a4c8793f_26 e
example : tests check_4799a4c8793f_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门应当建立畅通有效的政企沟通机制，
建立或设立事项
-/
def check_4799a4c8793f_31 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门", "畅通有效的政企沟通机制"⟩
theorem rule_4799a4c8793f_31 (e : Evidence) :
    review check_4799a4c8793f_31 e = .missing ↔ gap check_4799a4c8793f_31 e :=
  gap_iff check_4799a4c8793f_31 e
example : tests check_4799a4c8793f_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第四十七条（节选）　县（市、区）物业管理行政主管部门应当建立物业管理区域档案。
建立或设立事项
-/
def check_834934156f6d_47 : Rule := ⟨.establish, "县（市、区）物业管理行政主管部门", "物业管理区域档案"⟩
theorem rule_834934156f6d_47 (e : Evidence) :
    review check_834934156f6d_47 e = .missing ↔ gap check_834934156f6d_47 e :=
  gap_iff check_834934156f6d_47 e
example : tests check_834934156f6d_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第二十条（节选）　电动车维修企业应当建立维修台账，
建立或设立事项
-/
def check_9eb4f95aee79_20 : Rule := ⟨.establish, "电动车维修企业", "维修台账"⟩
theorem rule_9eb4f95aee79_20 (e : Evidence) :
    review check_9eb4f95aee79_20 e = .missing ↔ gap check_9eb4f95aee79_20 e :=
  gap_iff check_9eb4f95aee79_20 e
example : tests check_9eb4f95aee79_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第十三条（节选）　市、县（市、区）人民政府应当制定相关政策，
制定文件
-/
def check_94e0c61a0ba0_13 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "相关政策"⟩
theorem rule_94e0c61a0ba0_13 (e : Evidence) :
    review check_94e0c61a0ba0_13 e = .missing ↔ gap check_94e0c61a0ba0_13 e :=
  gap_iff check_94e0c61a0ba0_13 e
example : tests check_94e0c61a0ba0_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
