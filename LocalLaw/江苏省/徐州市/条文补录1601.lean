import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第十七条（节选）　市、县（市）城市管理行政主管部门应当建立停车信息管理和发布系统，
建立或设立事项
-/
def check_afc6089e8fc8_17 : Rule := ⟨.establish, "市、县（市）城市管理行政主管部门", "停车信息管理和发布系统"⟩
theorem rule_afc6089e8fc8_17 (e : Evidence) :
    review check_afc6089e8fc8_17 e = .missing ↔ gap check_afc6089e8fc8_17 e :=
  gap_iff check_afc6089e8fc8_17 e
example : tests check_afc6089e8fc8_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第二十六条（节选）　公安部门应当建立养犬违法记录档案，
建立或设立事项
-/
def check_eec5fca10179_26 : Rule := ⟨.establish, "公安部门", "养犬违法记录档案"⟩
theorem rule_eec5fca10179_26 (e : Evidence) :
    review check_eec5fca10179_26 e = .missing ↔ gap check_eec5fca10179_26 e :=
  gap_iff check_eec5fca10179_26 e
example : tests check_eec5fca10179_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第五条（节选）　市、县（市）、区人民政府应当将农业机械安全监督管理纳入政府安全生产目标考核，
纳入或列入事项
-/
def check_98023ace6ed6_5 : Rule := ⟨.includeIn "政府安全生产目标考核", "市、县（市）、区人民政府", "农业机械安全监督管理"⟩
theorem rule_98023ace6ed6_5 (e : Evidence) :
    review check_98023ace6ed6_5 e = .missing ↔ gap check_98023ace6ed6_5 e :=
  gap_iff check_98023ace6ed6_5 e
example : tests check_98023ace6ed6_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第四条（节选）　市交通运输主管部门应当将县（市）、铜山区、贾汪区交通运输主管部门对农村公路的管理、养护工作纳入年度目标考核。
纳入或列入事项
-/
def check_80198ae73d36_4 : Rule := ⟨.includeIn "年度目标考核", "市交通运输主管部门", "县（市）、铜山区、贾汪区交通运输主管部门对农村公路的管理、养护工作"⟩
theorem rule_80198ae73d36_4 (e : Evidence) :
    review check_80198ae73d36_4 e = .missing ↔ gap check_80198ae73d36_4 e :=
  gap_iff check_80198ae73d36_4 e
example : tests check_80198ae73d36_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当将出租汽车综合服务区纳入城市基础设施建设规划，
纳入或列入事项
-/
def check_c6581baf50d3_38 : Rule := ⟨.includeIn "城市基础设施建设规划", "市、县（市、区）人民政府", "出租汽车综合服务区"⟩
theorem rule_c6581baf50d3_38 (e : Evidence) :
    review check_c6581baf50d3_38 e = .missing ↔ gap check_c6581baf50d3_38 e :=
  gap_iff check_c6581baf50d3_38 e
example : tests check_c6581baf50d3_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第四十二条（节选）　交通运输、公安、工业和信息化、税务、市场监督管理、网信、发展改革、人力资源和社会保障等部门，应当建立出租汽车客运行业联合监管机制，
建立或设立事项
-/
def check_c6581baf50d3_42 : Rule := ⟨.establish, "交通运输、公安、工业和信息化、税务、市场监督管理、网信、发展改革、人力资源和社会保障等部门，", "出租汽车客运行业联合监管机制"⟩
theorem rule_c6581baf50d3_42 (e : Evidence) :
    review check_c6581baf50d3_42 e = .missing ↔ gap check_c6581baf50d3_42 e :=
  gap_iff check_c6581baf50d3_42 e
example : tests check_c6581baf50d3_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当制定产业引导扶持政策，
制定文件
-/
def check_ce53811ab09c_44 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "产业引导扶持政策"⟩
theorem rule_ce53811ab09c_44 (e : Evidence) :
    review check_ce53811ab09c_44 e = .missing ↔ gap check_ce53811ab09c_44 e :=
  gap_iff check_ce53811ab09c_44 e
example : tests check_ce53811ab09c_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当将历史文化名城保护利用资金纳入本级财政预算，
纳入或列入事项
-/
def check_ce53811ab09c_49 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "历史文化名城保护利用资金"⟩
theorem rule_ce53811ab09c_49 (e : Evidence) :
    review check_ce53811ab09c_49 e = .missing ↔ gap check_ce53811ab09c_49 e :=
  gap_iff check_ce53811ab09c_49 e
example : tests check_ce53811ab09c_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当建立历史文化名城保护工作数字化信息平台，
建立或设立事项
-/
def check_ce53811ab09c_53 : Rule := ⟨.establish, "市、县（市、区）人民政府", "历史文化名城保护工作数字化信息平台"⟩
theorem rule_ce53811ab09c_53 (e : Evidence) :
    review check_ce53811ab09c_53 e = .missing ↔ gap check_ce53811ab09c_53 e :=
  gap_iff check_ce53811ab09c_53 e
example : tests check_ce53811ab09c_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第五十五条（节选）　市、县（市、区）人民政府及其相关部门应当建立历史文化名城保护日常巡查管理制度，
建立或设立事项
-/
def check_ce53811ab09c_55 : Rule := ⟨.establish, "市、县（市、区）人民政府及其相关部门", "历史文化名城保护日常巡查管理制度"⟩
theorem rule_ce53811ab09c_55 (e : Evidence) :
    review check_ce53811ab09c_55 e = .missing ↔ gap check_ce53811ab09c_55 e :=
  gap_iff check_ce53811ab09c_55 e
example : tests check_ce53811ab09c_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第五条（节选）　市、县（市）、铜山区、贾汪区（以下简称市、县）人民政府应当将发展城乡供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_150bbff7aa16_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、铜山区、贾汪区（以下简称市、县）人民政府", "发展城乡供水事业"⟩
theorem rule_150bbff7aa16_5 (e : Evidence) :
    review check_150bbff7aa16_5 e = .missing ↔ gap check_150bbff7aa16_5 e :=
  gap_iff check_150bbff7aa16_5 e
example : tests check_150bbff7aa16_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当建立健全网格员职业技能培训机制。
建立与健全事项
-/
def check_82a0736ffbda_27 : Rule := ⟨.both, "市、县（市）、区人民政府", "网格员职业技能培训机制"⟩
theorem rule_82a0736ffbda_27 (e : Evidence) :
    review check_82a0736ffbda_27 e = .missing ↔ gap check_82a0736ffbda_27 e :=
  gap_iff check_82a0736ffbda_27 e
example : tests check_82a0736ffbda_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四条（节选）　市、县（市）、区人民政府应当将基础教育纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_66676db82969_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "基础教育"⟩
theorem rule_66676db82969_4 (e : Evidence) :
    review check_66676db82969_4 e = .missing ↔ gap check_66676db82969_4 e :=
  gap_iff check_66676db82969_4 e
example : tests check_66676db82969_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第八条（节选）　市、县（市）、区人民政府应当建立城乡统一的基础教育经费保障机制，
建立或设立事项
-/
def check_66676db82969_8 : Rule := ⟨.establish, "市、县（市）、区人民政府", "城乡统一的基础教育经费保障机制"⟩
theorem rule_66676db82969_8 (e : Evidence) :
    review check_66676db82969_8 e = .missing ↔ gap check_66676db82969_8 e :=
  gap_iff check_66676db82969_8 e
example : tests check_66676db82969_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第九条（节选）　市、县（市）、区教育主管部门应当建立教育资源预警机制，
建立或设立事项
-/
def check_66676db82969_9 : Rule := ⟨.establish, "市、县（市）、区教育主管部门", "教育资源预警机制"⟩
theorem rule_66676db82969_9 (e : Evidence) :
    review check_66676db82969_9 e = .missing ↔ gap check_66676db82969_9 e :=
  gap_iff check_66676db82969_9 e
example : tests check_66676db82969_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三十九条（节选）　市、县（市）、区教育主管部门和中小学应当完善作业长效管理机制、作业资源共享机制，
健全或完善事项
-/
def check_66676db82969_39 : Rule := ⟨.improve, "市、县（市）、区教育主管部门和中小学", "作业长效管理机制、作业资源共享机制"⟩
theorem rule_66676db82969_39 (e : Evidence) :
    review check_66676db82969_39 e = .missing ↔ gap check_66676db82969_39 e :=
  gap_iff check_66676db82969_39 e
example : tests check_66676db82969_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四十三条（节选）　市、县（市）、区人民政府及其教育督导机构应当建立健全教育评估监测机制，
建立与健全事项
-/
def check_66676db82969_43 : Rule := ⟨.both, "市、县（市）、区人民政府及其教育督导机构", "教育评估监测机制"⟩
theorem rule_66676db82969_43 (e : Evidence) :
    review check_66676db82969_43 e = .missing ↔ gap check_66676db82969_43 e :=
  gap_iff check_66676db82969_43 e
example : tests check_66676db82969_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第六条（节选）　市、县（市、区）人民政府应当设立专项资金，
建立或设立事项
-/
def check_1c57a82d2139_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "专项资金"⟩
theorem rule_1c57a82d2139_6 (e : Evidence) :
    review check_1c57a82d2139_6 e = .missing ↔ gap check_1c57a82d2139_6 e :=
  gap_iff check_1c57a82d2139_6 e
example : tests check_1c57a82d2139_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当建立、健全生产安全事故预警和应急救援工作体系，
建立与健全事项
-/
def check_5de143724a26_39 : Rule := ⟨.both, "市、县（市、区）人民政府", "生产安全事故预警和应急救援工作体系"⟩
theorem rule_5de143724a26_39 (e : Evidence) :
    review check_5de143724a26_39 e = .missing ↔ gap check_5de143724a26_39 e :=
  gap_iff check_5de143724a26_39 e
example : tests check_5de143724a26_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第七条（节选）　市人民政府应当制定优惠政策，
制定文件
-/
def check_43566d1db24d_7 : Rule := ⟨.formulate, "市人民政府", "优惠政策"⟩
theorem rule_43566d1db24d_7 (e : Evidence) :
    review check_43566d1db24d_7 e = .missing ↔ gap check_43566d1db24d_7 e :=
  gap_iff check_43566d1db24d_7 e
example : tests check_43566d1db24d_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第四条（节选）　市、县（市、区）和镇人民政府应当将市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_8f2932b79cb1_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）和镇人民政府", "市容和环境卫生事业"⟩
theorem rule_8f2932b79cb1_4 (e : Evidence) :
    review check_8f2932b79cb1_4 e = .missing ↔ gap check_8f2932b79cb1_4 e :=
  gap_iff check_8f2932b79cb1_4 e
example : tests check_8f2932b79cb1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第十三条（节选）　工程建设单位应当完善建筑垃圾减量化管理体系，
健全或完善事项
-/
def check_9489090903e0_13 : Rule := ⟨.improve, "工程建设单位", "建筑垃圾减量化管理体系"⟩
theorem rule_9489090903e0_13 (e : Evidence) :
    review check_9489090903e0_13 e = .missing ↔ gap check_9489090903e0_13 e :=
  gap_iff check_9489090903e0_13 e
example : tests check_9489090903e0_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第四条（节选）　市、县（市、区）人民政府应当将快递业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6d93102ff9e3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "快递业发展"⟩
theorem rule_6d93102ff9e3_4 (e : Evidence) :
    review check_6d93102ff9e3_4 e = .missing ↔ gap check_6d93102ff9e3_4 e :=
  gap_iff check_6d93102ff9e3_4 e
example : tests check_6d93102ff9e3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第十四条（节选）　市、县（市、区）人民政府应当将乡村寄递物流体系建设纳入公共基础设施建设范围，
纳入或列入事项
-/
def check_6d93102ff9e3_14 : Rule := ⟨.includeIn "公共基础设施建设范围", "市、县（市、区）人民政府", "乡村寄递物流体系建设"⟩
theorem rule_6d93102ff9e3_14 (e : Evidence) :
    review check_6d93102ff9e3_14 e = .missing ↔ gap check_6d93102ff9e3_14 e :=
  gap_iff check_6d93102ff9e3_14 e
example : tests check_6d93102ff9e3_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第二十六条（节选）　经营快递业务的企业应当制定快递末端服务网点管理制度，
制定文件
-/
def check_6d93102ff9e3_26 : Rule := ⟨.formulate, "经营快递业务的企业", "快递末端服务网点管理制度"⟩
theorem rule_6d93102ff9e3_26 (e : Evidence) :
    review check_6d93102ff9e3_26 e = .missing ↔ gap check_6d93102ff9e3_26 e :=
  gap_iff check_6d93102ff9e3_26 e
example : tests check_6d93102ff9e3_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第三十条（节选）　经营快递业务的企业应当制定快递业务高峰期应急预案，
制定文件
-/
def check_6d93102ff9e3_30 : Rule := ⟨.formulate, "经营快递业务的企业", "快递业务高峰期应急预案"⟩
theorem rule_6d93102ff9e3_30 (e : Evidence) :
    review check_6d93102ff9e3_30 e = .missing ↔ gap check_6d93102ff9e3_30 e :=
  gap_iff check_6d93102ff9e3_30 e
example : tests check_6d93102ff9e3_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第四十五条（节选）　经营快递业务的企业应当建立合理的考核奖惩制度，
建立或设立事项
-/
def check_6d93102ff9e3_45 : Rule := ⟨.establish, "经营快递业务的企业", "合理的考核奖惩制度"⟩
theorem rule_6d93102ff9e3_45 (e : Evidence) :
    review check_6d93102ff9e3_45 e = .missing ↔ gap check_6d93102ff9e3_45 e :=
  gap_iff check_6d93102ff9e3_45 e
example : tests check_6d93102ff9e3_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第九条（节选）　市、县（市）、区人民政府应当将房屋使用安全监督管理工作经费列入财政预算，
纳入或列入事项
-/
def check_63d14417e4a3_9 : Rule := ⟨.includeIn "财政预算", "市、县（市）、区人民政府", "房屋使用安全监督管理工作经费"⟩
theorem rule_63d14417e4a3_9 (e : Evidence) :
    review check_63d14417e4a3_9 e = .missing ↔ gap check_63d14417e4a3_9 e :=
  gap_iff check_63d14417e4a3_9 e
example : tests check_63d14417e4a3_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第三十九条（节选）　县（市）、区房屋安全行政主管部门应当建立危险房屋信息登记、注销制度，
建立或设立事项
-/
def check_63d14417e4a3_39 : Rule := ⟨.establish, "县（市）、区房屋安全行政主管部门", "危险房屋信息登记、注销制度"⟩
theorem rule_63d14417e4a3_39 (e : Evidence) :
    review check_63d14417e4a3_39 e = .missing ↔ gap check_63d14417e4a3_39 e :=
  gap_iff check_63d14417e4a3_39 e
example : tests check_63d14417e4a3_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第十五条（节选）　工程监理单位应当将扬尘污染防治纳入工程监理范围，
纳入或列入事项
-/
def check_daf7360b461e_15 : Rule := ⟨.includeIn "工程监理范围", "工程监理单位", "扬尘污染防治"⟩
theorem rule_daf7360b461e_15 (e : Evidence) :
    review check_daf7360b461e_15 e = .missing ↔ gap check_daf7360b461e_15 e :=
  gap_iff check_daf7360b461e_15 e
example : tests check_daf7360b461e_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第十七条（节选）　因工程建设需要拆除、改动公共排水设施的，建设单位应当制定拆除、改动方案，
制定文件
-/
def check_a5a38bfea25f_17 : Rule := ⟨.formulate, "因工程建设需要拆除、改动公共排水设施的，建设单位", "拆除、改动方案"⟩
theorem rule_a5a38bfea25f_17 (e : Evidence) :
    review check_a5a38bfea25f_17 e = .missing ↔ gap check_a5a38bfea25f_17 e :=
  gap_iff check_a5a38bfea25f_17 e
example : tests check_a5a38bfea25f_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第二十五条（节选）　运营单位和负责污泥运输、处理处置的单位应当建立污泥转运联单制度，
建立或设立事项
-/
def check_a5a38bfea25f_25 : Rule := ⟨.establish, "运营单位和负责污泥运输、处理处置的单位", "污泥转运联单制度"⟩
theorem rule_a5a38bfea25f_25 (e : Evidence) :
    review check_a5a38bfea25f_25 e = .missing ↔ gap check_a5a38bfea25f_25 e :=
  gap_iff check_a5a38bfea25f_25 e
example : tests check_a5a38bfea25f_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第四条（节选）　文明行为促进工作应当完善党委统一领导、政府组织实施、各方分工负责、社会积极参与的工作机制，
健全或完善事项
-/
def check_ff3fe3fcde9a_4 : Rule := ⟨.improve, "文明行为促进工作", "党委统一领导、政府组织实施、各方分工负责、社会积极参与的工作机制"⟩
theorem rule_ff3fe3fcde9a_4 (e : Evidence) :
    review check_ff3fe3fcde9a_4 e = .missing ↔ gap check_ff3fe3fcde9a_4 e :=
  gap_iff check_ff3fe3fcde9a_4 e
example : tests check_ff3fe3fcde9a_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第五条（节选）　市、县（市）、区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ff3fe3fcde9a_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "文明行为促进工作"⟩
theorem rule_ff3fe3fcde9a_5 (e : Evidence) :
    review check_ff3fe3fcde9a_5 e = .missing ↔ gap check_ff3fe3fcde9a_5 e :=
  gap_iff check_ff3fe3fcde9a_5 e
example : tests check_ff3fe3fcde9a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第十七条（节选）　市、县（市）、区人民政府应当建立旅游监测和旅游公共信息咨询服务平台，
建立或设立事项
-/
def check_fd78f67ece92_17 : Rule := ⟨.establish, "市、县（市）、区人民政府", "旅游监测和旅游公共信息咨询服务平台"⟩
theorem rule_fd78f67ece92_17 (e : Evidence) :
    review check_fd78f67ece92_17 e = .missing ↔ gap check_fd78f67ece92_17 e :=
  gap_iff check_fd78f67ece92_17 e
example : tests check_fd78f67ece92_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第四十条（节选）　旅游景区应当建立承载量预警机制，
建立或设立事项
-/
def check_fd78f67ece92_40 : Rule := ⟨.establish, "旅游景区", "承载量预警机制"⟩
theorem rule_fd78f67ece92_40 (e : Evidence) :
    review check_fd78f67ece92_40 e = .missing ↔ gap check_fd78f67ece92_40 e :=
  gap_iff check_fd78f67ece92_40 e
example : tests check_fd78f67ece92_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第五条（节选）　景区管理机构应当建立景区土地和建筑物数据库，
建立或设立事项
-/
def check_60a15d8de365_5 : Rule := ⟨.establish, "景区管理机构", "景区土地和建筑物数据库"⟩
theorem rule_60a15d8de365_5 (e : Evidence) :
    review check_60a15d8de365_5 e = .missing ↔ gap check_60a15d8de365_5 e :=
  gap_iff check_60a15d8de365_5 e
example : tests check_60a15d8de365_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第九条（节选）　市、县（市）、区人民政府有关部门和残疾人联合会应当建立、完善残疾人康复救助制度，
建立与健全事项
-/
def check_77dfcd2e29d2_9 : Rule := ⟨.both, "市、县（市）、区人民政府有关部门和残疾人联合会", "残疾人康复救助制度"⟩
theorem rule_77dfcd2e29d2_9 (e : Evidence) :
    review check_77dfcd2e29d2_9 e = .missing ↔ gap check_77dfcd2e29d2_9 e :=
  gap_iff check_77dfcd2e29d2_9 e
example : tests check_77dfcd2e29d2_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二十六条（节选）　公安、交通运输等部门和残疾人联合会应当完善残疾人驾驶机动车管理制度，
健全或完善事项
-/
def check_77dfcd2e29d2_26 : Rule := ⟨.improve, "公安、交通运输等部门和残疾人联合会", "残疾人驾驶机动车管理制度"⟩
theorem rule_77dfcd2e29d2_26 (e : Evidence) :
    review check_77dfcd2e29d2_26 e = .missing ↔ gap check_77dfcd2e29d2_26 e :=
  gap_iff check_77dfcd2e29d2_26 e
example : tests check_77dfcd2e29d2_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十条（节选）　化工园区应当建立专家参与消防救援联动制度。
建立或设立事项
-/
def check_352ab8a51149_20 : Rule := ⟨.establish, "化工园区", "专家参与消防救援联动制度"⟩
theorem rule_352ab8a51149_20 (e : Evidence) :
    review check_352ab8a51149_20 e = .missing ↔ gap check_352ab8a51149_20 e :=
  gap_iff check_352ab8a51149_20 e
example : tests check_352ab8a51149_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第五条（节选）　学前教育机构、中小学、大中专院校应当将消防安全知识纳入教学内容，
纳入或列入事项
-/
def check_87418de26d2b_5 : Rule := ⟨.includeIn "教学内容", "学前教育机构、中小学、大中专院校", "消防安全知识"⟩
theorem rule_87418de26d2b_5 (e : Evidence) :
    review check_87418de26d2b_5 e = .missing ↔ gap check_87418de26d2b_5 e :=
  gap_iff check_87418de26d2b_5 e
example : tests check_87418de26d2b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第十五条（节选）　市人民政府应当建立淮海战役红色资源名录数据库，
建立或设立事项
-/
def check_735915ceab09_15 : Rule := ⟨.establish, "市人民政府", "淮海战役红色资源名录数据库"⟩
theorem rule_735915ceab09_15 (e : Evidence) :
    review check_735915ceab09_15 e = .missing ↔ gap check_735915ceab09_15 e :=
  gap_iff check_735915ceab09_15 e
example : tests check_735915ceab09_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第十五条（节选）　市、县（市）、区应当完善健康教育工作网络，
健全或完善事项
-/
def check_e049e6c4dd10_15 : Rule := ⟨.improve, "市、县（市）、区", "健康教育工作网络"⟩
theorem rule_e049e6c4dd10_15 (e : Evidence) :
    review check_e049e6c4dd10_15 e = .missing ↔ gap check_e049e6c4dd10_15 e :=
  gap_iff check_e049e6c4dd10_15 e
example : tests check_e049e6c4dd10_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第五条（节选）　市、县（市）、区应当建立平安建设协调机制，
建立或设立事项
-/
def check_a94ebaa7eec6_5 : Rule := ⟨.establish, "市、县（市）、区", "平安建设协调机制"⟩
theorem rule_a94ebaa7eec6_5 (e : Evidence) :
    review check_a94ebaa7eec6_5 e = .missing ↔ gap check_a94ebaa7eec6_5 e :=
  gap_iff check_a94ebaa7eec6_5 e
example : tests check_a94ebaa7eec6_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第六条（节选）　市、县（市）、区人民政府应当将矛盾纠纷预防化解工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a94ebaa7eec6_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "矛盾纠纷预防化解工作"⟩
theorem rule_a94ebaa7eec6_6 (e : Evidence) :
    review check_a94ebaa7eec6_6 e = .missing ↔ gap check_a94ebaa7eec6_6 e :=
  gap_iff check_a94ebaa7eec6_6 e
example : tests check_a94ebaa7eec6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第二十九条（节选）　依法承担行政裁决职责的行政机关应当将承担的行政裁决事项纳入行政权力清单，
纳入或列入事项
-/
def check_a94ebaa7eec6_29 : Rule := ⟨.includeIn "行政权力清单", "依法承担行政裁决职责的行政机关", "承担的行政裁决事项"⟩
theorem rule_a94ebaa7eec6_29 (e : Evidence) :
    review check_a94ebaa7eec6_29 e = .missing ↔ gap check_a94ebaa7eec6_29 e :=
  gap_iff check_a94ebaa7eec6_29 e
example : tests check_a94ebaa7eec6_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十七条（节选）　市、县（市）、区应当建立矛盾纠纷预防化解综合信息平台，
建立或设立事项
-/
def check_a94ebaa7eec6_37 : Rule := ⟨.establish, "市、县（市）、区", "矛盾纠纷预防化解综合信息平台"⟩
theorem rule_a94ebaa7eec6_37 (e : Evidence) :
    review check_a94ebaa7eec6_37 e = .missing ↔ gap check_a94ebaa7eec6_37 e :=
  gap_iff check_a94ebaa7eec6_37 e
example : tests check_a94ebaa7eec6_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第六条（节选）　市、县（市、区）人民政府应当将老年教育列入国民经济和社会发展的总体规划，
纳入或列入事项
-/
def check_b254fc823888_6 : Rule := ⟨.includeIn "国民经济和社会发展的总体规划", "市、县（市、区）人民政府", "老年教育"⟩
theorem rule_b254fc823888_6 (e : Evidence) :
    review check_b254fc823888_6 e = .missing ↔ gap check_b254fc823888_6 e :=
  gap_iff check_b254fc823888_6 e
example : tests check_b254fc823888_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第十六条（节选）　市、县（市）、区人民政府应当建立质量公众满意度测评和有奖举报制度。
建立或设立事项
-/
def check_aa4c9ac8c224_16 : Rule := ⟨.establish, "市、县（市）、区人民政府", "质量公众满意度测评和有奖举报制度"⟩
theorem rule_aa4c9ac8c224_16 (e : Evidence) :
    review check_aa4c9ac8c224_16 e = .missing ↔ gap check_aa4c9ac8c224_16 e :=
  gap_iff check_aa4c9ac8c224_16 e
example : tests check_aa4c9ac8c224_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第十七条（节选）　市、县（市）、区人民政府应当建立质量安全事故调查处理制度，
建立或设立事项
-/
def check_aa4c9ac8c224_17 : Rule := ⟨.establish, "市、县（市）、区人民政府", "质量安全事故调查处理制度"⟩
theorem rule_aa4c9ac8c224_17 (e : Evidence) :
    review check_aa4c9ac8c224_17 e = .missing ↔ gap check_aa4c9ac8c224_17 e :=
  gap_iff check_aa4c9ac8c224_17 e
example : tests check_aa4c9ac8c224_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当健全就业服务体系，
健全或完善事项
-/
def check_2dc5c7b23265_16 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "就业服务体系"⟩
theorem rule_2dc5c7b23265_16 (e : Evidence) :
    review check_2dc5c7b23265_16 e = .missing ↔ gap check_2dc5c7b23265_16 e :=
  gap_iff check_2dc5c7b23265_16 e
example : tests check_2dc5c7b23265_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第四条（节选）　市人民政府、骆马湖区域内县级人民政府（以下简称相关县级人民政府）应当将骆马湖水环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1933e621584d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府、骆马湖区域内县级人民政府（以下简称相关县级人民政府）", "骆马湖水环境保护工作"⟩
theorem rule_1933e621584d_4 (e : Evidence) :
    review check_1933e621584d_4 e = .missing ↔ gap check_1933e621584d_4 e :=
  gap_iff check_1933e621584d_4 e
example : tests check_1933e621584d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第七条（节选）　市人民政府、相关县级人民政府应当将骆马湖水环境保护经费纳入本级财政预算。
纳入或列入事项
-/
def check_1933e621584d_7 : Rule := ⟨.includeIn "本级财政预算", "市人民政府、相关县级人民政府", "骆马湖水环境保护经费"⟩
theorem rule_1933e621584d_7 (e : Evidence) :
    review check_1933e621584d_7 e = .missing ↔ gap check_1933e621584d_7 e :=
  gap_iff check_1933e621584d_7 e
example : tests check_1933e621584d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第三十条（节选）　市人民政府、相关县级人民政府应当建立骆马湖区域水环境联合执法机制，
建立或设立事项
-/
def check_1933e621584d_30 : Rule := ⟨.establish, "市人民政府、相关县级人民政府", "骆马湖区域水环境联合执法机制"⟩
theorem rule_1933e621584d_30 (e : Evidence) :
    review check_1933e621584d_30 e = .missing ↔ gap check_1933e621584d_30 e :=
  gap_iff check_1933e621584d_30 e
example : tests check_1933e621584d_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
