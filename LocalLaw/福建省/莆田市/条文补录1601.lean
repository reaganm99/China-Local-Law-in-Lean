import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第二十五条（节选）　在东圳库区内进行可能造成水土流失的生产建设活动，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_e06f906e2bcf_25 : Rule := ⟨.compile, "在东圳库区内进行可能造成水土流失的生产建设活动，生产建设单位", "水土保持方案"⟩
theorem rule_e06f906e2bcf_25 (e : Evidence) :
    review check_e06f906e2bcf_25 e = .missing ↔ gap check_e06f906e2bcf_25 e :=
  gap_iff check_e06f906e2bcf_25 e
example : tests check_e06f906e2bcf_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第八条（节选）　市、县城乡规划主管部门应当将布局专项规划内容纳入控制性详细规划，
纳入或列入事项
-/
def check_cd641ea89486_8 : Rule := ⟨.includeIn "控制性详细规划", "市、县城乡规划主管部门", "布局专项规划内容"⟩
theorem rule_cd641ea89486_8 (e : Evidence) :
    review check_cd641ea89486_8 e = .missing ↔ gap check_cd641ea89486_8 e :=
  gap_iff check_cd641ea89486_8 e
example : tests check_cd641ea89486_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市分级诊疗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
原文节选
第五条（节选）　市、县（区）人民政府应当健全完善以强基层为重点的分级诊疗服务体系，
健全或完善事项
-/
def check_ead69f0e87cd_5 : Rule := ⟨.improve, "市、县（区）人民政府", "完善以强基层为重点的分级诊疗服务体系"⟩
theorem rule_ead69f0e87cd_5 (e : Evidence) :
    review check_ead69f0e87cd_5 e = .missing ↔ gap check_ead69f0e87cd_5 e :=
  gap_iff check_ead69f0e87cd_5 e
example : tests check_ead69f0e87cd_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第十五条（节选）　市、县（区）人民政府应当建立历史文化名城保护与管理信息平台，
建立或设立事项
-/
def check_13d559671429_15 : Rule := ⟨.establish, "市、县（区）人民政府", "历史文化名城保护与管理信息平台"⟩
theorem rule_13d559671429_15 (e : Evidence) :
    review check_13d559671429_15 e = .missing ↔ gap check_13d559671429_15 e :=
  gap_iff check_13d559671429_15 e
example : tests check_13d559671429_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第四条（节选）　市、县（区）、乡（镇）人民政府应当将城乡环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_eed03bb2e2ef_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）、乡（镇）人民政府", "城乡环境卫生事业"⟩
theorem rule_eed03bb2e2ef_4 (e : Evidence) :
    review check_eed03bb2e2ef_4 e = .missing ↔ gap check_eed03bb2e2ef_4 e :=
  gap_iff check_eed03bb2e2ef_4 e
example : tests check_eed03bb2e2ef_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第三十二条（节选）　市、县（区）人民政府应当将城乡环境卫生事业所需经费列入同级财政预算，
纳入或列入事项
-/
def check_eed03bb2e2ef_32 : Rule := ⟨.includeIn "同级财政预算", "市、县（区）人民政府", "城乡环境卫生事业所需经费"⟩
theorem rule_eed03bb2e2ef_32 (e : Evidence) :
    review check_eed03bb2e2ef_32 e = .missing ↔ gap check_eed03bb2e2ef_32 e :=
  gap_iff check_eed03bb2e2ef_32 e
example : tests check_eed03bb2e2ef_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第十二条（节选）　市、区人民政府应当建立健全城市黑臭水体治理机制和防止水体返黑返臭长效机制，
建立与健全事项
-/
def check_af721c0a1854_12 : Rule := ⟨.both, "市、区人民政府", "城市黑臭水体治理机制和防止水体返黑返臭长效机制"⟩
theorem rule_af721c0a1854_12 (e : Evidence) :
    review check_af721c0a1854_12 e = .missing ↔ gap check_af721c0a1854_12 e :=
  gap_iff check_af721c0a1854_12 e
example : tests check_af721c0a1854_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第四条（节选）　市、县（区）人民政府应当把城市园林绿化事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_11ff289ebeb2_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市园林绿化事业"⟩
theorem rule_11ff289ebeb2_4 (e : Evidence) :
    review check_11ff289ebeb2_4 e = .missing ↔ gap check_11ff289ebeb2_4 e :=
  gap_iff check_11ff289ebeb2_4 e
example : tests check_11ff289ebeb2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第五条（节选）　市、区人民政府应当将绿心保护经费纳入本级预算，
纳入或列入事项
-/
def check_f705b891eeef_5 : Rule := ⟨.includeIn "本级预算", "市、区人民政府", "绿心保护经费"⟩
theorem rule_f705b891eeef_5 (e : Evidence) :
    review check_f705b891eeef_5 e = .missing ↔ gap check_f705b891eeef_5 e :=
  gap_iff check_f705b891eeef_5 e
example : tests check_f705b891eeef_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第二十六条（节选）　市有关主管部门、区人民政府应当建立部门、区域协作保护机制，
建立或设立事项
-/
def check_f705b891eeef_26 : Rule := ⟨.establish, "市有关主管部门、区人民政府", "部门、区域协作保护机制"⟩
theorem rule_f705b891eeef_26 (e : Evidence) :
    review check_f705b891eeef_26 e = .missing ↔ gap check_f705b891eeef_26 e :=
  gap_iff check_f705b891eeef_26 e
example : tests check_f705b891eeef_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第四条（节选）　市、县（区）人民政府应当将山体保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d4e72af1d765_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "山体保护工作"⟩
theorem rule_d4e72af1d765_4 (e : Evidence) :
    review check_d4e72af1d765_4 e = .missing ↔ gap check_d4e72af1d765_4 e :=
  gap_iff check_d4e72af1d765_4 e
example : tests check_d4e72af1d765_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立山体保护协调机制和联合执法制度，
建立或设立事项
-/
def check_d4e72af1d765_22 : Rule := ⟨.establish, "市、县（区）人民政府", "山体保护协调机制和联合执法制度"⟩
theorem rule_d4e72af1d765_22 (e : Evidence) :
    review check_d4e72af1d765_22 e = .missing ↔ gap check_d4e72af1d765_22 e :=
  gap_iff check_d4e72af1d765_22 e
example : tests check_d4e72af1d765_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十一条（节选）　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当制定文明服务规范，
制定文件
-/
def check_cbbd90c03a4a_11 : Rule := ⟨.formulate, "政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等", "文明服务规范"⟩
theorem rule_cbbd90c03a4a_11 (e : Evidence) :
    review check_cbbd90c03a4a_11 e = .missing ↔ gap check_cbbd90c03a4a_11 e :=
  gap_iff check_cbbd90c03a4a_11 e
example : tests check_cbbd90c03a4a_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第二十七条（节选）　市、县（区）人民政府应当建立健全综合整治工作机制和查处协调联动机制，
建立与健全事项
-/
def check_cbbd90c03a4a_27 : Rule := ⟨.both, "市、县（区）人民政府", "综合整治工作机制和查处协调联动机制"⟩
theorem rule_cbbd90c03a4a_27 (e : Evidence) :
    review check_cbbd90c03a4a_27 e = .missing ↔ gap check_cbbd90c03a4a_27 e :=
  gap_iff check_cbbd90c03a4a_27 e
example : tests check_cbbd90c03a4a_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十七条（节选）　市人民政府及有关部门应当制定具体标准和程序，
制定文件
-/
def check_cbbd90c03a4a_37 : Rule := ⟨.formulate, "市人民政府及有关部门", "具体标准和程序"⟩
theorem rule_cbbd90c03a4a_37 (e : Evidence) :
    review check_cbbd90c03a4a_37 e = .missing ↔ gap check_cbbd90c03a4a_37 e :=
  gap_iff check_cbbd90c03a4a_37 e
example : tests check_cbbd90c03a4a_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第七条（节选）　市、县（区）人民政府应当将流域保护工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_e0ba4add2a02_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "流域保护工作"⟩
theorem rule_e0ba4add2a02_7 (e : Evidence) :
    review check_e0ba4add2a02_7 e = .missing ↔ gap check_e0ba4add2a02_7 e :=
  gap_iff check_e0ba4add2a02_7 e
example : tests check_e0ba4add2a02_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第三十七条（节选）　市、县（区）人民政府应当将流域保护目标完成情况纳入对本级有关主管部门及其负责人和下级人民政府及其负责人的年度和任期考核评价内容。
纳入或列入事项
-/
def check_e0ba4add2a02_37 : Rule := ⟨.includeIn "对本级有关主管部门及其负责人和下级人民政府及其负责人的年度和任期考核评价内容", "市、县（区）人民政府", "流域保护目标完成情况"⟩
theorem rule_e0ba4add2a02_37 (e : Evidence) :
    review check_e0ba4add2a02_37 e = .missing ↔ gap check_e0ba4add2a02_37 e :=
  gap_iff check_e0ba4add2a02_37 e
example : tests check_e0ba4add2a02_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第十一条（节选）　湄洲岛管委会应当制定建筑风貌规划和技术规范，
制定文件
-/
def check_684a47b083b5_11 : Rule := ⟨.formulate, "湄洲岛管委会", "建筑风貌规划和技术规范"⟩
theorem rule_684a47b083b5_11 (e : Evidence) :
    review check_684a47b083b5_11 e = .missing ↔ gap check_684a47b083b5_11 e :=
  gap_iff check_684a47b083b5_11 e
example : tests check_684a47b083b5_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第十二条（节选）　市、县（区）人民政府应当将莆仙戏保护传承经费列入本级财政预算。
纳入或列入事项
-/
def check_17ec0f94fb37_12 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "莆仙戏保护传承经费"⟩
theorem rule_17ec0f94fb37_12 (e : Evidence) :
    review check_17ec0f94fb37_12 e = .missing ↔ gap check_17ec0f94fb37_12 e :=
  gap_iff check_17ec0f94fb37_12 e
example : tests check_17ec0f94fb37_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第十五条（节选）　市、县（区）人民政府应当将莆仙戏演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_17ec0f94fb37_15 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县（区）人民政府", "莆仙戏演出"⟩
theorem rule_17ec0f94fb37_15 (e : Evidence) :
    review check_17ec0f94fb37_15 e = .missing ↔ gap check_17ec0f94fb37_15 e :=
  gap_iff check_17ec0f94fb37_15 e
example : tests check_17ec0f94fb37_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
