import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第七条（节选）　市、县人民政府应当将中小学校、幼儿园布局专项规划编制经费纳入本级财政预算，
纳入或列入事项
-/
def check_582952536ed1_7 : Rule := ⟨.includeIn "本级财政预算", "市、县人民政府", "中小学校、幼儿园布局专项规划编制经费"⟩
theorem rule_582952536ed1_7 (e : Evidence) :
    review check_582952536ed1_7 e = .missing ↔ gap check_582952536ed1_7 e :=
  gap_iff check_582952536ed1_7 e
example : tests check_582952536ed1_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第十八条（节选）　市人民政府城乡规划主管部门应当制定完善城市设计、专项规划、控制性详细规划动态维护的启动情形清单和动态维护程序规定，
制定文件
-/
def check_a828623c4362_18 : Rule := ⟨.formulate, "市人民政府城乡规划主管部门", "完善城市设计、专项规划、控制性详细规划动态维护的启动情形清单和动态维护程序规定"⟩
theorem rule_a828623c4362_18 (e : Evidence) :
    review check_a828623c4362_18 e = .missing ↔ gap check_a828623c4362_18 e :=
  gap_iff check_a828623c4362_18 e
example : tests check_a828623c4362_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第五十五条（节选）　城乡规划、城市管理行政执法、住房和城乡建设等部门，应当将城乡规划实施过程中建设、施工、监理、规划编制、勘察设计、测绘、规划技术服务等单位及个人违反城乡规划法律、法规的行为纳入社会信用档案。
纳入或列入事项
-/
def check_a828623c4362_55 : Rule := ⟨.includeIn "社会信用档案", "城乡规划、城市管理行政执法、住房和城乡建设等部门，", "城乡规划实施过程中建设、施工、监理、规划编制、勘察设计、测绘、规划技术服务等单位及个人违反城乡规划法律、法规的行为"⟩
theorem rule_a828623c4362_55 (e : Evidence) :
    review check_a828623c4362_55 e = .missing ↔ gap check_a828623c4362_55 e :=
  gap_iff check_a828623c4362_55 e
example : tests check_a828623c4362_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第四条（节选）　市、县人民政府应当建立城市公共汽电车客运工作协调机制，
建立或设立事项
-/
def check_897f0c3823e0_4 : Rule := ⟨.establish, "市、县人民政府", "城市公共汽电车客运工作协调机制"⟩
theorem rule_897f0c3823e0_4 (e : Evidence) :
    review check_897f0c3823e0_4 e = .missing ↔ gap check_897f0c3823e0_4 e :=
  gap_iff check_897f0c3823e0_4 e
example : tests check_897f0c3823e0_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第二十条（节选）　市、县人民政府应当制定城市公共汽电车客运成本规制和财政补贴补偿办法，
制定文件
-/
def check_897f0c3823e0_20 : Rule := ⟨.formulate, "市、县人民政府", "城市公共汽电车客运成本规制和财政补贴补偿办法"⟩
theorem rule_897f0c3823e0_20 (e : Evidence) :
    review check_897f0c3823e0_20 e = .missing ↔ gap check_897f0c3823e0_20 e :=
  gap_iff check_897f0c3823e0_20 e
example : tests check_897f0c3823e0_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第十二条（节选）　市、县、区人民政府应当建立涵盖生产、流通、消费等领域的城市生活垃圾源头减量工作机制，
建立或设立事项
-/
def check_7c1199979800_12 : Rule := ⟨.establish, "市、县、区人民政府", "涵盖生产、流通、消费等领域的城市生活垃圾源头减量工作机制"⟩
theorem rule_7c1199979800_12 (e : Evidence) :
    review check_7c1199979800_12 e = .missing ↔ gap check_7c1199979800_12 e :=
  gap_iff check_7c1199979800_12 e
example : tests check_7c1199979800_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第十一条（节选）　建设项目监理单位应当将扬尘污染防治纳入工程监理范围，
纳入或列入事项
-/
def check_da13e6aa35ea_11 : Rule := ⟨.includeIn "工程监理范围", "建设项目监理单位", "扬尘污染防治"⟩
theorem rule_da13e6aa35ea_11 (e : Evidence) :
    review check_da13e6aa35ea_11 e = .missing ↔ gap check_da13e6aa35ea_11 e :=
  gap_iff check_da13e6aa35ea_11 e
example : tests check_da13e6aa35ea_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_85561b286fe0_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_85561b286fe0_5 (e : Evidence) :
    review check_85561b286fe0_5 e = .missing ↔ gap check_85561b286fe0_5 e :=
  gap_iff check_85561b286fe0_5 e
example : tests check_85561b286fe0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第二十六条（节选）　行政执法部门之间应当建立信息共享和执法合作机制。
建立或设立事项
-/
def check_85561b286fe0_26 : Rule := ⟨.establish, "行政执法部门之间", "信息共享和执法合作机制"⟩
theorem rule_85561b286fe0_26 (e : Evidence) :
    review check_85561b286fe0_26 e = .missing ↔ gap check_85561b286fe0_26 e :=
  gap_iff check_85561b286fe0_26 e
example : tests check_85561b286fe0_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第二十七条（节选）　窗口单位和服务行业应当制定文明服务规范，
制定文件
-/
def check_85561b286fe0_27 : Rule := ⟨.formulate, "窗口单位和服务行业", "文明服务规范"⟩
theorem rule_85561b286fe0_27 (e : Evidence) :
    review check_85561b286fe0_27 e = .missing ↔ gap check_85561b286fe0_27 e :=
  gap_iff check_85561b286fe0_27 e
example : tests check_85561b286fe0_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第十八条（节选）　经批准在风景区建设工程项目，建设和施工单位应当制定污染防治和水土保持方案，
制定文件
-/
def check_0db1a9cfba58_18 : Rule := ⟨.formulate, "经批准在风景区建设工程项目，建设和施工单位", "污染防治和水土保持方案"⟩
theorem rule_0db1a9cfba58_18 (e : Evidence) :
    review check_0db1a9cfba58_18 e = .missing ↔ gap check_0db1a9cfba58_18 e :=
  gap_iff check_0db1a9cfba58_18 e
example : tests check_0db1a9cfba58_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第三十三条（节选）　市、县、区人民政府应当建立常规生态调度机制和河湖生态补水长效机制，
建立或设立事项
-/
def check_dca7a61bd553_33 : Rule := ⟨.establish, "市、县、区人民政府", "常规生态调度机制和河湖生态补水长效机制"⟩
theorem rule_dca7a61bd553_33 (e : Evidence) :
    review check_dca7a61bd553_33 e = .missing ↔ gap check_dca7a61bd553_33 e :=
  gap_iff check_dca7a61bd553_33 e
example : tests check_dca7a61bd553_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
