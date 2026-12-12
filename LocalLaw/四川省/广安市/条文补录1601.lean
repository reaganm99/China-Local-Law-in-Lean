import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第二十九条（节选）　市、县级相关部门应当建立协调配合机制，
建立或设立事项
-/
def check_b074ccfd5f01_29 : Rule := ⟨.establish, "市、县级相关部门", "协调配合机制"⟩
theorem rule_b074ccfd5f01_29 (e : Evidence) :
    review check_b074ccfd5f01_29 e = .missing ↔ gap check_b074ccfd5f01_29 e :=
  gap_iff check_b074ccfd5f01_29 e
example : tests check_b074ccfd5f01_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第四条（节选）　市、县（市、区）人民政府负责辖区内城乡污水处理工作，应当将污水处理工作纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_7a56283a42de_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、县（市、区）人民政府负责辖区内城乡污水处理工作，", "污水处理工作"⟩
theorem rule_7a56283a42de_4 (e : Evidence) :
    review check_7a56283a42de_4 e = .missing ↔ gap check_7a56283a42de_4 e :=
  gap_iff check_7a56283a42de_4 e
example : tests check_7a56283a42de_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第四条（节选）　市、县级人民政府应当将城市绿化纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_95a3f9332520_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、县级人民政府", "城市绿化"⟩
theorem rule_95a3f9332520_4 (e : Evidence) :
    review check_95a3f9332520_4 e = .missing ↔ gap check_95a3f9332520_4 e :=
  gap_iff check_95a3f9332520_4 e
example : tests check_95a3f9332520_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第五条（节选）　各职能部门应当建立执法案件查处协作机制。
建立或设立事项
-/
def check_95a3f9332520_5 : Rule := ⟨.establish, "各职能部门", "执法案件查处协作机制"⟩
theorem rule_95a3f9332520_5 (e : Evidence) :
    review check_95a3f9332520_5 e = .missing ↔ gap check_95a3f9332520_5 e :=
  gap_iff check_95a3f9332520_5 e
example : tests check_95a3f9332520_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二十三条（节选）　市、县级人民政府住房城乡建设主管部门应当建立海绵城市设施运行维护的监督和考核制度，
建立或设立事项
-/
def check_5e4999fb96d6_23 : Rule := ⟨.establish, "市、县级人民政府住房城乡建设主管部门", "海绵城市设施运行维护的监督和考核制度"⟩
theorem rule_5e4999fb96d6_23 (e : Evidence) :
    review check_5e4999fb96d6_23 e = .missing ↔ gap check_5e4999fb96d6_23 e :=
  gap_iff check_5e4999fb96d6_23 e
example : tests check_5e4999fb96d6_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第十三条（节选）　市、县（市、区）人民政府红色资源主管部门应当完善管理机制，
健全或完善事项
-/
def check_f9e301db3516_13 : Rule := ⟨.improve, "市、县（市、区）人民政府红色资源主管部门", "管理机制"⟩
theorem rule_f9e301db3516_13 (e : Evidence) :
    review check_f9e301db3516_13 e = .missing ↔ gap check_f9e301db3516_13 e :=
  gap_iff check_f9e301db3516_13 e
example : tests check_f9e301db3516_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第五条（节选）　市、县级人民政府应当将集中式饮用水水源保护和供水基础设施建设纳入国民经济和社会发展规划以及相应城市总体规划，
纳入或列入事项
-/
def check_6d672fd32cbf_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及相应城市总体规划", "市、县级人民政府", "集中式饮用水水源保护和供水基础设施建设"⟩
theorem rule_6d672fd32cbf_5 (e : Evidence) :
    review check_6d672fd32cbf_5 e = .missing ↔ gap check_6d672fd32cbf_5 e :=
  gap_iff check_6d672fd32cbf_5 e
example : tests check_6d672fd32cbf_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第十六条（节选）　集中式饮用水水源保护区所在地的环境保护、水行政、住房和城乡建设、卫生计生、农业、林业、公安、城市管理行政执法等相关部门，应当建立集中式饮用水水源保护和应急的联合监测、联合执法、应急联动、信息共享的协作机制。
建立或设立事项
-/
def check_6d672fd32cbf_16 : Rule := ⟨.establish, "集中式饮用水水源保护区所在地的环境保护、水行政、住房和城乡建设、卫生计生、农业、林业、公安、城市管理行政执法等相关部门，", "集中式饮用水水源保护和应急的联合监测、联合执法、应急联动、信息共享的协作机制"⟩
theorem rule_6d672fd32cbf_16 (e : Evidence) :
    review check_6d672fd32cbf_16 e = .missing ↔ gap check_6d672fd32cbf_16 e :=
  gap_iff check_6d672fd32cbf_16 e
example : tests check_6d672fd32cbf_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第三十九条（节选）　市、县级人民政府及其相关部门应当建立健全管理制度，
建立与健全事项
-/
def check_23d23624f703_39 : Rule := ⟨.both, "市、县级人民政府及其相关部门", "管理制度"⟩
theorem rule_23d23624f703_39 (e : Evidence) :
    review check_23d23624f703_39 e = .missing ↔ gap check_23d23624f703_39 e :=
  gap_iff check_23d23624f703_39 e
example : tests check_23d23624f703_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
