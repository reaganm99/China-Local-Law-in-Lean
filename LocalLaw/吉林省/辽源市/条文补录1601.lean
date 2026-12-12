import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第四十三条（节选）　市、县（区）人民政府应当制定完善冰雪消费促进政策，
制定文件
-/
def check_da4e42fac18c_43 : Rule := ⟨.formulate, "市、县（区）人民政府", "完善冰雪消费促进政策"⟩
theorem rule_da4e42fac18c_43 (e : Evidence) :
    review check_da4e42fac18c_43 e = .missing ↔ gap check_da4e42fac18c_43 e :=
  gap_iff check_da4e42fac18c_43 e
example : tests check_da4e42fac18c_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第十四条（节选）　市、县人民政府应当将城乡社区综合服务设施建设纳入国土空间规划，
纳入或列入事项
-/
def check_81363e7a7b78_14 : Rule := ⟨.includeIn "国土空间规划", "市、县人民政府", "城乡社区综合服务设施建设"⟩
theorem rule_81363e7a7b78_14 (e : Evidence) :
    review check_81363e7a7b78_14 e = .missing ↔ gap check_81363e7a7b78_14 e :=
  gap_iff check_81363e7a7b78_14 e
example : tests check_81363e7a7b78_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第三十四条（节选）　市、县（区）人民政府及其有关部门应当制定支持社区社会组织发展的政策措施，
制定文件
-/
def check_81363e7a7b78_34 : Rule := ⟨.formulate, "市、县（区）人民政府及其有关部门", "支持社区社会组织发展的政策措施"⟩
theorem rule_81363e7a7b78_34 (e : Evidence) :
    review check_81363e7a7b78_34 e = .missing ↔ gap check_81363e7a7b78_34 e :=
  gap_iff check_81363e7a7b78_34 e
example : tests check_81363e7a7b78_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第三十六条（节选）　市、县（区）人民政府应当将城乡社区治理所需经费纳入本级财政预算。
纳入或列入事项
-/
def check_81363e7a7b78_36 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "城乡社区治理所需经费"⟩
theorem rule_81363e7a7b78_36 (e : Evidence) :
    review check_81363e7a7b78_36 e = .missing ↔ gap check_81363e7a7b78_36 e :=
  gap_iff check_81363e7a7b78_36 e
example : tests check_81363e7a7b78_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第五条（节选）　市、区人民政府应当将城市绿化的建设和维护纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_d5bbabc1c327_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "城市绿化的建设和维护"⟩
theorem rule_d5bbabc1c327_5 (e : Evidence) :
    review check_d5bbabc1c327_5 e = .missing ↔ gap check_d5bbabc1c327_5 e :=
  gap_iff check_d5bbabc1c327_5 e
example : tests check_d5bbabc1c327_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第十九条（节选）　城市绿化行政主管部门应当制定年度绿化计划，
制定文件
-/
def check_d5bbabc1c327_19 : Rule := ⟨.formulate, "城市绿化行政主管部门", "年度绿化计划"⟩
theorem rule_d5bbabc1c327_19 (e : Evidence) :
    review check_d5bbabc1c327_19 e = .missing ↔ gap check_d5bbabc1c327_19 e :=
  gap_iff check_d5bbabc1c327_19 e
example : tests check_d5bbabc1c327_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第二十七条（节选）　国家机关、企事业单位、社会团体应当将文明行为规范纳入本单位职业规范要求和岗位培训内容。
纳入或列入事项
-/
def check_4bd7faafca9d_27 : Rule := ⟨.includeIn "本单位职业规范要求和岗位培训内容", "国家机关、企事业单位、社会团体", "文明行为规范"⟩
theorem rule_4bd7faafca9d_27 (e : Evidence) :
    review check_4bd7faafca9d_27 e = .missing ↔ gap check_4bd7faafca9d_27 e :=
  gap_iff check_4bd7faafca9d_27 e
example : tests check_4bd7faafca9d_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第五条（节选）　市、县、区人民政府应当将水源保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_84ac870ae1df_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县、区人民政府", "水源保护工作"⟩
theorem rule_84ac870ae1df_5 (e : Evidence) :
    review check_84ac870ae1df_5 e = .missing ↔ gap check_84ac870ae1df_5 e :=
  gap_iff check_84ac870ae1df_5 e
example : tests check_84ac870ae1df_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第三十二条（节选）　饮用水水源管理单位和二级保护区、准保护区可能发生水污染事故的企事业单位，应当制定饮用水水源污染事故应急处置方案，
制定文件
-/
def check_84ac870ae1df_32 : Rule := ⟨.formulate, "饮用水水源管理单位和二级保护区、准保护区可能发生水污染事故的企事业单位，", "饮用水水源污染事故应急处置方案"⟩
theorem rule_84ac870ae1df_32 (e : Evidence) :
    review check_84ac870ae1df_32 e = .missing ↔ gap check_84ac870ae1df_32 e :=
  gap_iff check_84ac870ae1df_32 e
example : tests check_84ac870ae1df_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第五条（节选）　市、梅花鹿产业发展重点县（区）人民政府应当将梅花鹿产业发展纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_4376fc22870e_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、梅花鹿产业发展重点县（区）人民政府", "梅花鹿产业发展"⟩
theorem rule_4376fc22870e_5 (e : Evidence) :
    review check_4376fc22870e_5 e = .missing ↔ gap check_4376fc22870e_5 e :=
  gap_iff check_4376fc22870e_5 e
example : tests check_4376fc22870e_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第十八条（节选）　河道垃圾治理主管机关应当建立信息共享和执法协作机制，
建立或设立事项
-/
def check_5e7102f40bf4_18 : Rule := ⟨.establish, "河道垃圾治理主管机关", "信息共享和执法协作机制"⟩
theorem rule_5e7102f40bf4_18 (e : Evidence) :
    review check_5e7102f40bf4_18 e = .missing ↔ gap check_5e7102f40bf4_18 e :=
  gap_iff check_5e7102f40bf4_18 e
example : tests check_5e7102f40bf4_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
