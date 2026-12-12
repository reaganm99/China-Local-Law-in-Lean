import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第三条（节选）　市、县（市、区）人民政府应当将农村集体聚餐纳入食品安全监督管理工作范围，
纳入或列入事项
-/
def check_0cfe4cb3aca7_3 : Rule := ⟨.includeIn "食品安全监督管理工作范围", "市、县（市、区）人民政府", "农村集体聚餐"⟩
theorem rule_0cfe4cb3aca7_3 (e : Evidence) :
    review check_0cfe4cb3aca7_3 e = .missing ↔ gap check_0cfe4cb3aca7_3 e :=
  gap_iff check_0cfe4cb3aca7_3 e
example : tests check_0cfe4cb3aca7_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第二十条（节选）　县（市、区）市场监督管理部门应当建立食品安全信用档案，
建立或设立事项
-/
def check_0cfe4cb3aca7_20 : Rule := ⟨.establish, "县（市、区）市场监督管理部门", "食品安全信用档案"⟩
theorem rule_0cfe4cb3aca7_20 (e : Evidence) :
    review check_0cfe4cb3aca7_20 e = .missing ↔ gap check_0cfe4cb3aca7_20 e :=
  gap_iff check_0cfe4cb3aca7_20 e
example : tests check_0cfe4cb3aca7_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五条（节选）　市、县（市、区）人民政府应当将城市市容市貌规划、建设和管理纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_acb4bdf41d93_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市市容市貌规划、建设和管理"⟩
theorem rule_acb4bdf41d93_5 (e : Evidence) :
    review check_acb4bdf41d93_5 e = .missing ↔ gap check_acb4bdf41d93_5 e :=
  gap_iff check_acb4bdf41d93_5 e
example : tests check_acb4bdf41d93_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五十八条（节选）　市、县（市、区）应当建立健全党委统一领导、党政齐抓共管、全社会积极参与的体制机制和市、区、街道、社区党组织四级联动机制。
建立与健全事项
-/
def check_acb4bdf41d93_58 : Rule := ⟨.both, "市、县（市、区）", "党委统一领导、党政齐抓共管、全社会积极参与的体制机制和市、区、街道、社区党组织四级联动机制"⟩
theorem rule_acb4bdf41d93_58 (e : Evidence) :
    review check_acb4bdf41d93_58 e = .missing ↔ gap check_acb4bdf41d93_58 e :=
  gap_iff check_acb4bdf41d93_58 e
example : tests check_acb4bdf41d93_58 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第四条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9baf11b4df71_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_9baf11b4df71_4 (e : Evidence) :
    review check_9baf11b4df71_4 e = .missing ↔ gap check_9baf11b4df71_4 e :=
  gap_iff check_9baf11b4df71_4 e
example : tests check_9baf11b4df71_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当制定扶持优惠政策，
制定文件
-/
def check_9baf11b4df71_25 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "扶持优惠政策"⟩
theorem rule_9baf11b4df71_25 (e : Evidence) :
    review check_9baf11b4df71_25 e = .missing ↔ gap check_9baf11b4df71_25 e :=
  gap_iff check_9baf11b4df71_25 e
example : tests check_9baf11b4df71_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第十六条（节选）　延安市、安塞区人民政府应当建立安塞腰鼓文化资源共享平台，
建立或设立事项
-/
def check_dc808ef86621_16 : Rule := ⟨.establish, "延安市、安塞区人民政府", "安塞腰鼓文化资源共享平台"⟩
theorem rule_dc808ef86621_16 (e : Evidence) :
    review check_dc808ef86621_16 e = .missing ↔ gap check_dc808ef86621_16 e :=
  gap_iff check_dc808ef86621_16 e
example : tests check_dc808ef86621_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第六条（节选）　市人民政府、宝塔区人民政府应当将宝塔山保护所需经费列入本级财政预算，
纳入或列入事项
-/
def check_f598022aefb8_6 : Rule := ⟨.includeIn "本级财政预算", "市人民政府、宝塔区人民政府", "宝塔山保护所需经费"⟩
theorem rule_f598022aefb8_6 (e : Evidence) :
    review check_f598022aefb8_6 e = .missing ↔ gap check_f598022aefb8_6 e :=
  gap_iff check_f598022aefb8_6 e
example : tests check_f598022aefb8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第二十八条（节选）　延安革命纪念地管理机构、县（市、区）文物主管部门应当建立监督检查和安全评估机制，
建立或设立事项
-/
def check_424ec1f04578_28 : Rule := ⟨.establish, "延安革命纪念地管理机构、县（市、区）文物主管部门", "监督检查和安全评估机制"⟩
theorem rule_424ec1f04578_28 (e : Evidence) :
    review check_424ec1f04578_28 e = .missing ↔ gap check_424ec1f04578_28 e :=
  gap_iff check_424ec1f04578_28 e
example : tests check_424ec1f04578_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第四条（节选）　市、县（区）人民政府应当将延河流域水污染防治工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_58458c5574c3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（区）人民政府", "延河流域水污染防治工作"⟩
theorem rule_58458c5574c3_4 (e : Evidence) :
    review check_58458c5574c3_4 e = .missing ↔ gap check_58458c5574c3_4 e :=
  gap_iff check_58458c5574c3_4 e
example : tests check_58458c5574c3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第十条（节选）　市、县（区）、乡（镇）人民政府和街道办事处应当将延河流域水污染防治工作纳入年度目标责任考核，
纳入或列入事项
-/
def check_58458c5574c3_10 : Rule := ⟨.includeIn "年度目标责任考核", "市、县（区）、乡（镇）人民政府和街道办事处", "延河流域水污染防治工作"⟩
theorem rule_58458c5574c3_10 (e : Evidence) :
    review check_58458c5574c3_10 e = .missing ↔ gap check_58458c5574c3_10 e :=
  gap_iff check_58458c5574c3_10 e
example : tests check_58458c5574c3_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三条（节选）　文明行为促进工作应当建立健全党委统一领导、政府组织实施、部门各负其责、社会共同参与的工作体制机制。
建立与健全事项
-/
def check_ba56def81081_3 : Rule := ⟨.both, "文明行为促进工作", "党委统一领导、政府组织实施、部门各负其责、社会共同参与的工作体制机制"⟩
theorem rule_ba56def81081_3 (e : Evidence) :
    review check_ba56def81081_3 e = .missing ↔ gap check_ba56def81081_3 e :=
  gap_iff check_ba56def81081_3 e
example : tests check_ba56def81081_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立健全文明行为促进工作目标责任制和考评制度，
建立与健全事项
-/
def check_ba56def81081_30 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明行为促进工作目标责任制和考评制度"⟩
theorem rule_ba56def81081_30 (e : Evidence) :
    review check_ba56def81081_30 e = .missing ↔ gap check_ba56def81081_30 e :=
  gap_iff check_ba56def81081_30 e
example : tests check_ba56def81081_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十七条（节选）　窗口服务行业和单位应当制定职业道德规范和优质服务标准，
制定文件
-/
def check_ba56def81081_37 : Rule := ⟨.formulate, "窗口服务行业和单位", "职业道德规范和优质服务标准"⟩
theorem rule_ba56def81081_37 (e : Evidence) :
    review check_ba56def81081_37 e = .missing ↔ gap check_ba56def81081_37 e :=
  gap_iff check_ba56def81081_37 e
example : tests check_ba56def81081_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第四条（节选）　市、县（市、区）人民政府应当将海绵城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4c81fa3ef5d0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "海绵城市建设"⟩
theorem rule_4c81fa3ef5d0_4 (e : Evidence) :
    review check_4c81fa3ef5d0_4 e = .missing ↔ gap check_4c81fa3ef5d0_4 e :=
  gap_iff check_4c81fa3ef5d0_4 e
example : tests check_4c81fa3ef5d0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第十二条（节选）　市、县（市、区）住房和城乡建设、水务、交通运输等部门应当将海绵城市设施工程质量纳入工程质量监管范围，
纳入或列入事项
-/
def check_4c81fa3ef5d0_12 : Rule := ⟨.includeIn "工程质量监管范围", "市、县（市、区）住房和城乡建设、水务、交通运输等部门", "海绵城市设施工程质量"⟩
theorem rule_4c81fa3ef5d0_12 (e : Evidence) :
    review check_4c81fa3ef5d0_12 e = .missing ↔ gap check_4c81fa3ef5d0_12 e :=
  gap_iff check_4c81fa3ef5d0_12 e
example : tests check_4c81fa3ef5d0_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第十六条（节选）　海绵城市设施运营维护主体应当建立健全管理制度，
建立与健全事项
-/
def check_4c81fa3ef5d0_16 : Rule := ⟨.both, "海绵城市设施运营维护主体", "管理制度"⟩
theorem rule_4c81fa3ef5d0_16 (e : Evidence) :
    review check_4c81fa3ef5d0_16 e = .missing ↔ gap check_4c81fa3ef5d0_16 e :=
  gap_iff check_4c81fa3ef5d0_16 e
example : tests check_4c81fa3ef5d0_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第十八条（节选）　市、县（市、区）住房和城乡建设、水务、交通运输、城市管理等部门应当制定行业领域的海绵城市设施运营维护管理制度，
制定文件
-/
def check_4c81fa3ef5d0_18 : Rule := ⟨.formulate, "市、县（市、区）住房和城乡建设、水务、交通运输、城市管理等部门", "行业领域的海绵城市设施运营维护管理制度"⟩
theorem rule_4c81fa3ef5d0_18 (e : Evidence) :
    review check_4c81fa3ef5d0_18 e = .missing ↔ gap check_4c81fa3ef5d0_18 e :=
  gap_iff check_4c81fa3ef5d0_18 e
example : tests check_4c81fa3ef5d0_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第二十三条（节选）　市、县（市、区）城市管理部门应当将海绵城市数据库和信息系统纳入数字化城市管理系统平台，
纳入或列入事项
-/
def check_4c81fa3ef5d0_23 : Rule := ⟨.includeIn "数字化城市管理系统平台", "市、县（市、区）城市管理部门", "海绵城市数据库和信息系统"⟩
theorem rule_4c81fa3ef5d0_23 (e : Evidence) :
    review check_4c81fa3ef5d0_23 e = .missing ↔ gap check_4c81fa3ef5d0_23 e :=
  gap_iff check_4c81fa3ef5d0_23 e
example : tests check_4c81fa3ef5d0_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全现代苹果市场体系，
建立与健全事项
-/
def check_3cef652fa6bf_20 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "现代苹果市场体系"⟩
theorem rule_3cef652fa6bf_20 (e : Evidence) :
    review check_3cef652fa6bf_20 e = .missing ↔ gap check_3cef652fa6bf_20 e :=
  gap_iff check_3cef652fa6bf_20 e
example : tests check_3cef652fa6bf_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全陕北民歌知识产权保护工作机制，
建立与健全事项
-/
def check_b33a8b7e0bf3_16 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "陕北民歌知识产权保护工作机制"⟩
theorem rule_b33a8b7e0bf3_16 (e : Evidence) :
    review check_b33a8b7e0bf3_16 e = .missing ↔ gap check_b33a8b7e0bf3_16 e :=
  gap_iff check_b33a8b7e0bf3_16 e
example : tests check_b33a8b7e0bf3_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当将陕北民歌保护传承发展经费列入本级年度财政预算，
纳入或列入事项
-/
def check_b33a8b7e0bf3_27 : Rule := ⟨.includeIn "本级年度财政预算", "市、县（市、区）人民政府", "陕北民歌保护传承发展经费"⟩
theorem rule_b33a8b7e0bf3_27 (e : Evidence) :
    review check_b33a8b7e0bf3_27 e = .missing ↔ gap check_b33a8b7e0bf3_27 e :=
  gap_iff check_b33a8b7e0bf3_27 e
example : tests check_b33a8b7e0bf3_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将陕北民歌演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_b33a8b7e0bf3_28 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县（市、区）人民政府", "陕北民歌演出"⟩
theorem rule_b33a8b7e0bf3_28 (e : Evidence) :
    review check_b33a8b7e0bf3_28 e = .missing ↔ gap check_b33a8b7e0bf3_28 e :=
  gap_iff check_b33a8b7e0bf3_28 e
example : tests check_b33a8b7e0bf3_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第三条（节选）　市、县（市、区）人民政府应当将集中供热纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_670cafe70ca9_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "集中供热"⟩
theorem rule_670cafe70ca9_3 (e : Evidence) :
    review check_670cafe70ca9_3 e = .missing ↔ gap check_670cafe70ca9_3 e :=
  gap_iff check_670cafe70ca9_3 e
example : tests check_670cafe70ca9_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第八条（节选）　市、县（市、区）规划行政主管部门应当将集中供热专项规划相关内容纳入详细规划，
纳入或列入事项
-/
def check_670cafe70ca9_8 : Rule := ⟨.includeIn "详细规划", "市、县（市、区）规划行政主管部门", "集中供热专项规划相关内容"⟩
theorem rule_670cafe70ca9_8 (e : Evidence) :
    review check_670cafe70ca9_8 e = .missing ↔ gap check_670cafe70ca9_8 e :=
  gap_iff check_670cafe70ca9_8 e
example : tests check_670cafe70ca9_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第二十三条（节选）　市、县（市）价格主管部门应当建立煤（气）热价格联动机制，
建立或设立事项
-/
def check_670cafe70ca9_23 : Rule := ⟨.establish, "市、县（市）价格主管部门", "煤（气）热价格联动机制"⟩
theorem rule_670cafe70ca9_23 (e : Evidence) :
    review check_670cafe70ca9_23 e = .missing ↔ gap check_670cafe70ca9_23 e :=
  gap_iff check_670cafe70ca9_23 e
example : tests check_670cafe70ca9_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第三十六条（节选）　市、县（市、区）集中供热行政主管部门应当建立健全集中供热督导、监管制度，
建立与健全事项
-/
def check_670cafe70ca9_36 : Rule := ⟨.both, "市、县（市、区）集中供热行政主管部门", "集中供热督导、监管制度"⟩
theorem rule_670cafe70ca9_36 (e : Evidence) :
    review check_670cafe70ca9_36 e = .missing ↔ gap check_670cafe70ca9_36 e :=
  gap_iff check_670cafe70ca9_36 e
example : tests check_670cafe70ca9_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第二十条（节选）　市、县（市、区）文化主管部门应当制定本级非物质文化遗产代表性项目保护单位和代表性传承人评估办法，
制定文件
-/
def check_1a8d9de1585a_20 : Rule := ⟨.formulate, "市、县（市、区）文化主管部门", "本级非物质文化遗产代表性项目保护单位和代表性传承人评估办法"⟩
theorem rule_1a8d9de1585a_20 (e : Evidence) :
    review check_1a8d9de1585a_20 e = .missing ↔ gap check_1a8d9de1585a_20 e :=
  gap_iff check_1a8d9de1585a_20 e
example : tests check_1a8d9de1585a_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当将非物质文化遗产法律法规的宣传教育纳入普法规划和年度普法计划。
纳入或列入事项
-/
def check_1a8d9de1585a_38 : Rule := ⟨.includeIn "普法规划和年度普法计划", "市、县（市、区）人民政府", "非物质文化遗产法律法规的宣传教育"⟩
theorem rule_1a8d9de1585a_38 (e : Evidence) :
    review check_1a8d9de1585a_38 e = .missing ↔ gap check_1a8d9de1585a_38 e :=
  gap_iff check_1a8d9de1585a_38 e
example : tests check_1a8d9de1585a_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第五条（节选）　市、魏长城所在地县人民政府应当将魏长城保护经费纳入本级财政预算，
纳入或列入事项
-/
def check_e7cd2e14b1ae_5 : Rule := ⟨.includeIn "本级财政预算", "市、魏长城所在地县人民政府", "魏长城保护经费"⟩
theorem rule_e7cd2e14b1ae_5 (e : Evidence) :
    review check_e7cd2e14b1ae_5 e = .missing ↔ gap check_e7cd2e14b1ae_5 e :=
  gap_iff check_e7cd2e14b1ae_5 e
example : tests check_e7cd2e14b1ae_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
