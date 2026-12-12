import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第二十八条（节选）　县（市、区）人民政府应当制定退出宅基地奖励办法，
制定文件
-/
def check_3b9c2e28eaf3_28 : Rule := ⟨.formulate, "县（市、区）人民政府", "退出宅基地奖励办法"⟩
theorem rule_3b9c2e28eaf3_28 (e : Evidence) :
    review check_3b9c2e28eaf3_28 e = .missing ↔ gap check_3b9c2e28eaf3_28 e :=
  gap_iff check_3b9c2e28eaf3_28 e
example : tests check_3b9c2e28eaf3_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第十七条（节选）　县(市、区)人民政府应当建立农村饮用水水源保护跨行政区域的协商机制。
建立或设立事项
-/
def check_8221f45b0d5c_17 : Rule := ⟨.establish, "县(市、区)人民政府", "农村饮用水水源保护跨行政区域的协商机制"⟩
theorem rule_8221f45b0d5c_17 (e : Evidence) :
    review check_8221f45b0d5c_17 e = .missing ↔ gap check_8221f45b0d5c_17 e :=
  gap_iff check_8221f45b0d5c_17 e
example : tests check_8221f45b0d5c_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第二十五条（节选）　镇(乡)人民政府、街道办事处应当建立农村饮用水水源保护区（范围）的巡查制度，
建立或设立事项
-/
def check_8221f45b0d5c_25 : Rule := ⟨.establish, "镇(乡)人民政府、街道办事处", "农村饮用水水源保护区（范围）的巡查制度"⟩
theorem rule_8221f45b0d5c_25 (e : Evidence) :
    review check_8221f45b0d5c_25 e = .missing ↔ gap check_8221f45b0d5c_25 e :=
  gap_iff check_8221f45b0d5c_25 e
example : tests check_8221f45b0d5c_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第二十七条（节选）　市、县(市、区)人民政府、镇(乡)人民政府、街道办事处应当制定农村饮用水水源污染事故处置应急预案，
制定文件
-/
def check_8221f45b0d5c_27 : Rule := ⟨.formulate, "市、县(市、区)人民政府、镇(乡)人民政府、街道办事处", "农村饮用水水源污染事故处置应急预案"⟩
theorem rule_8221f45b0d5c_27 (e : Evidence) :
    review check_8221f45b0d5c_27 e = .missing ↔ gap check_8221f45b0d5c_27 e :=
  gap_iff check_8221f45b0d5c_27 e
example : tests check_8221f45b0d5c_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第十四条（节选）　城市绿地实行名录管理，市、县（市、区）城市园林绿化行政主管部门应当建立城市绿地管理名录，
建立或设立事项
-/
def check_381d4f5ef043_14 : Rule := ⟨.establish, "城市绿地实行名录管理，市、县（市、区）城市园林绿化行政主管部门", "城市绿地管理名录"⟩
theorem rule_381d4f5ef043_14 (e : Evidence) :
    review check_381d4f5ef043_14 e = .missing ↔ gap check_381d4f5ef043_14 e :=
  gap_iff check_381d4f5ef043_14 e
example : tests check_381d4f5ef043_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第十七条（节选）　城市绿地养护责任人应当建立管理制度，
建立或设立事项
-/
def check_381d4f5ef043_17 : Rule := ⟨.establish, "城市绿地养护责任人", "管理制度"⟩
theorem rule_381d4f5ef043_17 (e : Evidence) :
    review check_381d4f5ef043_17 e = .missing ↔ gap check_381d4f5ef043_17 e :=
  gap_iff check_381d4f5ef043_17 e
example : tests check_381d4f5ef043_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第四条（节选）　市、县（市、区）人民政府应当将建筑垃圾管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_48c968b262ab_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "建筑垃圾管理"⟩
theorem rule_48c968b262ab_4 (e : Evidence) :
    review check_48c968b262ab_4 e = .missing ↔ gap check_48c968b262ab_4 e :=
  gap_iff check_48c968b262ab_4 e
example : tests check_48c968b262ab_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当将符合条件的建筑垃圾综合利用项目列入循环经济发展规划，
纳入或列入事项
-/
def check_48c968b262ab_22 : Rule := ⟨.includeIn "循环经济发展规划", "市、县（市、区）人民政府", "符合条件的建筑垃圾综合利用项目"⟩
theorem rule_48c968b262ab_22 (e : Evidence) :
    review check_48c968b262ab_22 e = .missing ↔ gap check_48c968b262ab_22 e :=
  gap_iff check_48c968b262ab_22 e
example : tests check_48c968b262ab_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第九条（节选）　市、县（市、区）行政机关和其他国家机关应当完善政务服务办事流程，
健全或完善事项
-/
def check_f2c5ccbe066d_9 : Rule := ⟨.improve, "市、县（市、区）行政机关和其他国家机关", "政务服务办事流程"⟩
theorem rule_f2c5ccbe066d_9 (e : Evidence) :
    review check_f2c5ccbe066d_9 e = .missing ↔ gap check_f2c5ccbe066d_9 e :=
  gap_iff check_f2c5ccbe066d_9 e
example : tests check_f2c5ccbe066d_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第三十条（节选）　县（市、区）人民政府应当建立健全综合整治工作机制和查处协调联动机制，
建立与健全事项
-/
def check_f2c5ccbe066d_30 : Rule := ⟨.both, "县（市、区）人民政府", "综合整治工作机制和查处协调联动机制"⟩
theorem rule_f2c5ccbe066d_30 (e : Evidence) :
    review check_f2c5ccbe066d_30 e = .missing ↔ gap check_f2c5ccbe066d_30 e :=
  gap_iff check_f2c5ccbe066d_30 e
example : tests check_f2c5ccbe066d_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立文明行为促进工作考核评价制度，
建立或设立事项
-/
def check_f2c5ccbe066d_35 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文明行为促进工作考核评价制度"⟩
theorem rule_f2c5ccbe066d_35 (e : Evidence) :
    review check_f2c5ccbe066d_35 e = .missing ↔ gap check_f2c5ccbe066d_35 e :=
  gap_iff check_f2c5ccbe066d_35 e
example : tests check_f2c5ccbe066d_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第十二条（节选）　南雄市人民政府应当制定珠玑古巷历史文化资源修缮规范，
制定文件
-/
def check_53ddcadd0308_12 : Rule := ⟨.formulate, "南雄市人民政府", "珠玑古巷历史文化资源修缮规范"⟩
theorem rule_53ddcadd0308_12 (e : Evidence) :
    review check_53ddcadd0308_12 e = .missing ↔ gap check_53ddcadd0308_12 e :=
  gap_iff check_53ddcadd0308_12 e
example : tests check_53ddcadd0308_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第二十五条（节选）　利用珠玑古巷历史文化资源开展影视拍摄和公益性、群众性等大型户外活动，应当制定活动方案，
制定文件
-/
def check_53ddcadd0308_25 : Rule := ⟨.formulate, "利用珠玑古巷历史文化资源开展影视拍摄和公益性、群众性等大型户外活动，", "活动方案"⟩
theorem rule_53ddcadd0308_25 (e : Evidence) :
    review check_53ddcadd0308_25 e = .missing ↔ gap check_53ddcadd0308_25 e :=
  gap_iff check_53ddcadd0308_25 e
example : tests check_53ddcadd0308_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第九条（节选）　市、县（市、区）人民政府应当将红色资源保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6ed8869a1378_9 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "红色资源保护"⟩
theorem rule_6ed8869a1378_9 (e : Evidence) :
    review check_6ed8869a1378_9 e = .missing ↔ gap check_6ed8869a1378_9 e :=
  gap_iff check_6ed8869a1378_9 e
example : tests check_6ed8869a1378_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立红色资源保护名录。
建立或设立事项
-/
def check_6ed8869a1378_11 : Rule := ⟨.establish, "市、县（市、区）人民政府", "红色资源保护名录"⟩
theorem rule_6ed8869a1378_11 (e : Evidence) :
    review check_6ed8869a1378_11 e = .missing ↔ gap check_6ed8869a1378_11 e :=
  gap_iff check_6ed8869a1378_11 e
example : tests check_6ed8869a1378_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第十八条（节选）　市、县（市、区）文化行政主管部门应当建立红色资源保护评估机制，
建立或设立事项
-/
def check_6ed8869a1378_18 : Rule := ⟨.establish, "市、县（市、区）文化行政主管部门", "红色资源保护评估机制"⟩
theorem rule_6ed8869a1378_18 (e : Evidence) :
    review check_6ed8869a1378_18 e = .missing ↔ gap check_6ed8869a1378_18 e :=
  gap_iff check_6ed8869a1378_18 e
example : tests check_6ed8869a1378_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
