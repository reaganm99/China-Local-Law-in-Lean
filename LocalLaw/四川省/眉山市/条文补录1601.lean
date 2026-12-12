import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第九条（节选）　市、县（区）人民政府应当建立优化营商环境工作考核和激励机制，
建立或设立事项
-/
def check_3d593e3ad18e_9 : Rule := ⟨.establish, "市、县（区）人民政府", "优化营商环境工作考核和激励机制"⟩
theorem rule_3d593e3ad18e_9 (e : Evidence) :
    review check_3d593e3ad18e_9 e = .missing ↔ gap check_3d593e3ad18e_9 e :=
  gap_iff check_3d593e3ad18e_9 e
example : tests check_3d593e3ad18e_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第五十二条（节选）　市、县（区）人民政府应当建立以市场主体需求为导向的政务服务评价制度，
建立或设立事项
-/
def check_3d593e3ad18e_52 : Rule := ⟨.establish, "市、县（区）人民政府", "以市场主体需求为导向的政务服务评价制度"⟩
theorem rule_3d593e3ad18e_52 (e : Evidence) :
    review check_3d593e3ad18e_52 e = .missing ↔ gap check_3d593e3ad18e_52 e :=
  gap_iff check_3d593e3ad18e_52 e
example : tests check_3d593e3ad18e_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第七条（节选）　市、区县人民政府应当将农村人居环境治理所需经费列入同级财政预算。
纳入或列入事项
-/
def check_e94d9ca5beb4_7 : Rule := ⟨.includeIn "同级财政预算", "市、区县人民政府", "农村人居环境治理所需经费"⟩
theorem rule_e94d9ca5beb4_7 (e : Evidence) :
    review check_e94d9ca5beb4_7 e = .missing ↔ gap check_e94d9ca5beb4_7 e :=
  gap_iff check_e94d9ca5beb4_7 e
example : tests check_e94d9ca5beb4_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二十九条（节选）　市、区县人民政府及其有关部门应当建立完善农村饮用水水源地巡查监测和应急处置机制。
建立与健全事项
-/
def check_e94d9ca5beb4_29 : Rule := ⟨.both, "市、区县人民政府及其有关部门", "农村饮用水水源地巡查监测和应急处置机制"⟩
theorem rule_e94d9ca5beb4_29 (e : Evidence) :
    review check_e94d9ca5beb4_29 e = .missing ↔ gap check_e94d9ca5beb4_29 e :=
  gap_iff check_e94d9ca5beb4_29 e
example : tests check_e94d9ca5beb4_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三条（节选）　城市和县人民政府所在地镇应当制定城市规划，
制定文件
-/
def check_adfa622165bf_3 : Rule := ⟨.formulate, "城市和县人民政府所在地镇", "城市规划"⟩
theorem rule_adfa622165bf_3 (e : Evidence) :
    review check_adfa622165bf_3 e = .missing ↔ gap check_adfa622165bf_3 e :=
  gap_iff check_adfa622165bf_3 e
example : tests check_adfa622165bf_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第八条（节选）　市、县（区）人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_adfa622165bf_8 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "城乡规划的编制和管理经费"⟩
theorem rule_adfa622165bf_8 (e : Evidence) :
    review check_adfa622165bf_8 e = .missing ↔ gap check_adfa622165bf_8 e :=
  gap_iff check_adfa622165bf_8 e
example : tests check_adfa622165bf_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四十九条（节选）　市、县（区）、镇、乡人民政府应当建立监督检查机制，
建立或设立事项
-/
def check_adfa622165bf_49 : Rule := ⟨.establish, "市、县（区）、镇、乡人民政府", "监督检查机制"⟩
theorem rule_adfa622165bf_49 (e : Evidence) :
    review check_adfa622165bf_49 e = .missing ↔ gap check_adfa622165bf_49 e :=
  gap_iff check_adfa622165bf_49 e
example : tests check_adfa622165bf_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四条（节选）　市、区县人民政府应当将市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_97d3876da6a5_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区县人民政府", "市容和环境卫生事业"⟩
theorem rule_97d3876da6a5_4 (e : Evidence) :
    review check_97d3876da6a5_4 e = .missing ↔ gap check_97d3876da6a5_4 e :=
  gap_iff check_97d3876da6a5_4 e
example : tests check_97d3876da6a5_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第四条（节选）　市、区县人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_35ace803d647_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "文明行为促进工作"⟩
theorem rule_35ace803d647_4 (e : Evidence) :
    review check_35ace803d647_4 e = .missing ↔ gap check_35ace803d647_4 e :=
  gap_iff check_35ace803d647_4 e
example : tests check_35ace803d647_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第十八条（节选）　市、区县人民政府应当建立志愿服务、慈善公益、医学捐献、见义勇为等文明行为的促进保障和激励机制，
建立或设立事项
-/
def check_35ace803d647_18 : Rule := ⟨.establish, "市、区县人民政府", "志愿服务、慈善公益、医学捐献、见义勇为等文明行为的促进保障和激励机制"⟩
theorem rule_35ace803d647_18 (e : Evidence) :
    review check_35ace803d647_18 e = .missing ↔ gap check_35ace803d647_18 e :=
  gap_iff check_35ace803d647_18 e
example : tests check_35ace803d647_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第二十七条（节选）　市、区县人民政府应当建立文明行为激励约束机制。
建立或设立事项
-/
def check_35ace803d647_27 : Rule := ⟨.establish, "市、区县人民政府", "文明行为激励约束机制"⟩
theorem rule_35ace803d647_27 (e : Evidence) :
    review check_35ace803d647_27 e = .missing ↔ gap check_35ace803d647_27 e :=
  gap_iff check_35ace803d647_27 e
example : tests check_35ace803d647_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第四条（节选）　市、区县人民政府应当将物业管理工作纳入本地现代服务业发展规划、社区建设规划和社区治理体系，
纳入或列入事项
-/
def check_f8d46ccd85fa_4 : Rule := ⟨.includeIn "本地现代服务业发展规划、社区建设规划和社区治理体系", "市、区县人民政府", "物业管理工作"⟩
theorem rule_f8d46ccd85fa_4 (e : Evidence) :
    review check_f8d46ccd85fa_4 e = .missing ↔ gap check_f8d46ccd85fa_4 e :=
  gap_iff check_f8d46ccd85fa_4 e
example : tests check_f8d46ccd85fa_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第五十一条（节选）　市、区县人民政府住房和城乡建设主管部门应当建立物业服务信用评价体系，
建立或设立事项
-/
def check_f8d46ccd85fa_51 : Rule := ⟨.establish, "市、区县人民政府住房和城乡建设主管部门", "物业服务信用评价体系"⟩
theorem rule_f8d46ccd85fa_51 (e : Evidence) :
    review check_f8d46ccd85fa_51 e = .missing ↔ gap check_f8d46ccd85fa_51 e :=
  gap_iff check_f8d46ccd85fa_51 e
example : tests check_f8d46ccd85fa_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第六十八条（节选）　市、区县人民政府住房和城乡建设、公安、自然资源、生态环境、卫生健康、应急管理、市场监管、综合行政执法等主管部门应当建立违法违规行为投诉登记、办结回复制度，
建立或设立事项
-/
def check_f8d46ccd85fa_68 : Rule := ⟨.establish, "市、区县人民政府住房和城乡建设、公安、自然资源、生态环境、卫生健康、应急管理、市场监管、综合行政执法等主管部门", "违法违规行为投诉登记、办结回复制度"⟩
theorem rule_f8d46ccd85fa_68 (e : Evidence) :
    review check_f8d46ccd85fa_68 e = .missing ↔ gap check_f8d46ccd85fa_68 e :=
  gap_iff check_f8d46ccd85fa_68 e
example : tests check_f8d46ccd85fa_68 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第二十二条（节选）　黑龙滩水库内的涉水企事业单位应当健全生态环境保护工作制度，
健全或完善事项
-/
def check_1b8df62c3d2f_22 : Rule := ⟨.improve, "黑龙滩水库内的涉水企事业单位", "生态环境保护工作制度"⟩
theorem rule_1b8df62c3d2f_22 (e : Evidence) :
    review check_1b8df62c3d2f_22 e = .missing ↔ gap check_1b8df62c3d2f_22 e :=
  gap_iff check_1b8df62c3d2f_22 e
example : tests check_1b8df62c3d2f_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
