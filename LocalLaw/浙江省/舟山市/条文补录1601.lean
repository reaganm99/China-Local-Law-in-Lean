import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第二十六条（节选）　市、县（区）人民政府应当建立和完善出租汽车管理联合执法机制，
建立与健全事项
-/
def check_f6201bbfb285_26 : Rule := ⟨.both, "市、县（区）人民政府", "出租汽车管理联合执法机制"⟩
theorem rule_f6201bbfb285_26 (e : Evidence) :
    review check_f6201bbfb285_26 e = .missing ↔ gap check_f6201bbfb285_26 e :=
  gap_iff check_f6201bbfb285_26 e
example : tests check_f6201bbfb285_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第六条（节选）　市、县(区)人民政府应当将居家养老服务工作纳入国民经济和社会发展规划,建立、完善居家养老服务财政支持和保障制度,统筹协调居家养老服务工作。
纳入或列入事项
-/
def check_85b183fcd6e9_6 : Rule := ⟨.includeIn "国民经济和社会发展规划,建立、完善居家养老服务财政支持和保障制度,统筹协调居家养老服务工作", "市、县(区)人民政府", "居家养老服务工作"⟩
theorem rule_85b183fcd6e9_6 (e : Evidence) :
    review check_85b183fcd6e9_6 e = .missing ↔ gap check_85b183fcd6e9_6 e :=
  gap_iff check_85b183fcd6e9_6 e
example : tests check_85b183fcd6e9_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第二十三条（节选）　城市管理行政主管部门应当建立巡查制度，
建立或设立事项
-/
def check_ac2e5769b9c7_23 : Rule := ⟨.establish, "城市管理行政主管部门", "巡查制度"⟩
theorem rule_ac2e5769b9c7_23 (e : Evidence) :
    review check_ac2e5769b9c7_23 e = .missing ↔ gap check_ac2e5769b9c7_23 e :=
  gap_iff check_ac2e5769b9c7_23 e
example : tests check_ac2e5769b9c7_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第十四条（节选）　市、县（区）人民政府及其有关行政主管部门应当建立、健全相关制度，
建立与健全事项
-/
def check_93f0a4f444e3_14 : Rule := ⟨.both, "市、县（区）人民政府及其有关行政主管部门", "相关制度"⟩
theorem rule_93f0a4f444e3_14 (e : Evidence) :
    review check_93f0a4f444e3_14 e = .missing ↔ gap check_93f0a4f444e3_14 e :=
  gap_iff check_93f0a4f444e3_14 e
example : tests check_93f0a4f444e3_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第二十二条（节选）　市、县（区）应当建立文明行为记录制度，
建立或设立事项
-/
def check_93f0a4f444e3_22 : Rule := ⟨.establish, "市、县（区）", "文明行为记录制度"⟩
theorem rule_93f0a4f444e3_22 (e : Evidence) :
    review check_93f0a4f444e3_22 e = .missing ↔ gap check_93f0a4f444e3_22 e :=
  gap_iff check_93f0a4f444e3_22 e
example : tests check_93f0a4f444e3_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第十六条（节选）　市、县（区）人民政府应当建立健全民宿消费维权网络和多元化调解等工作机制，
建立与健全事项
-/
def check_2c5f88ec1d8a_16 : Rule := ⟨.both, "市、县（区）人民政府", "民宿消费维权网络和多元化调解等工作机制"⟩
theorem rule_2c5f88ec1d8a_16 (e : Evidence) :
    review check_2c5f88ec1d8a_16 e = .missing ↔ gap check_2c5f88ec1d8a_16 e :=
  gap_iff check_2c5f88ec1d8a_16 e
example : tests check_2c5f88ec1d8a_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第四条（节选）　市、县（区）人民政府应当将科技创新纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f721f1f9ba54_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "科技创新"⟩
theorem rule_f721f1f9ba54_4 (e : Evidence) :
    review check_f721f1f9ba54_4 e = .missing ↔ gap check_f721f1f9ba54_4 e :=
  gap_iff check_f721f1f9ba54_4 e
example : tests check_f721f1f9ba54_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十一条（节选）　市、县（区）人民政府应当建立企业研发投入补助制度，
建立或设立事项
-/
def check_f721f1f9ba54_11 : Rule := ⟨.establish, "市、县（区）人民政府", "企业研发投入补助制度"⟩
theorem rule_f721f1f9ba54_11 (e : Evidence) :
    review check_f721f1f9ba54_11 e = .missing ↔ gap check_f721f1f9ba54_11 e :=
  gap_iff check_f721f1f9ba54_11 e
example : tests check_f721f1f9ba54_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立以科研能力和创新成果为导向的科技人才分类评价机制。
建立或设立事项
-/
def check_f721f1f9ba54_24 : Rule := ⟨.establish, "市、县（区）人民政府", "以科研能力和创新成果为导向的科技人才分类评价机制"⟩
theorem rule_f721f1f9ba54_24 (e : Evidence) :
    review check_f721f1f9ba54_24 e = .missing ↔ gap check_f721f1f9ba54_24 e :=
  gap_iff check_f721f1f9ba54_24 e
example : tests check_f721f1f9ba54_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立财政对科技投入的持续稳定增长机制，
建立或设立事项
-/
def check_f721f1f9ba54_31 : Rule := ⟨.establish, "市、县（区）人民政府", "财政对科技投入的持续稳定增长机制"⟩
theorem rule_f721f1f9ba54_31 (e : Evidence) :
    review check_f721f1f9ba54_31 e = .missing ↔ gap check_f721f1f9ba54_31 e :=
  gap_iff check_f721f1f9ba54_31 e
example : tests check_f721f1f9ba54_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第四十一条（节选）　市、县（区）人民政府应当建立科技创新诚信监管机制。
建立或设立事项
-/
def check_f721f1f9ba54_41 : Rule := ⟨.establish, "市、县（区）人民政府", "科技创新诚信监管机制"⟩
theorem rule_f721f1f9ba54_41 (e : Evidence) :
    review check_f721f1f9ba54_41 e = .missing ↔ gap check_f721f1f9ba54_41 e :=
  gap_iff check_f721f1f9ba54_41 e
example : tests check_f721f1f9ba54_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
