import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第二十一条（节选）　对重大事故的处理结果，县(市、区)教育行政部门应当上报同级人民政府和上级教育行政部门。
报告报送要求
-/
def check_77ce52110c66_21 : Rule := ⟨"对重大事故的处理结果，县(市、区)教育行政部门", none, "", none, .report, "上报", "同级人民政府和上级教育行政部门"⟩
theorem rule_77ce52110c66_21 (e : Evidence) :
    review check_77ce52110c66_21 e = .missing ↔ gap check_77ce52110c66_21 e :=
  gap_iff check_77ce52110c66_21 e
example : tests check_77ce52110c66_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第九条（节选）　声环境质量标准适用区域范围和噪声敏感建筑物集中区域范围应当向社会公布。
公示公开要求
-/
def check_7ce56fcc2d7c_9 : Rule := ⟨"声环境质量标准适用区域范围和噪声敏感建筑物集中区域范围", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_7ce56fcc2d7c_9 (e : Evidence) :
    review check_7ce56fcc2d7c_9 e = .missing ↔ gap check_7ce56fcc2d7c_9 e :=
  gap_iff check_7ce56fcc2d7c_9 e
example : tests check_7ce56fcc2d7c_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第七条（节选）　建设主管部门应当在本年度年底前对下一年度实施的道路及地下管线计划向社会公示，
公示公开要求
-/
def check_42b2fb308f78_7 : Rule := ⟨"建设主管部门", none, "在本年度年底前对下一年度实施的道路及地下管线计划", some "向社会", .publish, "公示", ""⟩
theorem rule_42b2fb308f78_7 (e : Evidence) :
    review check_42b2fb308f78_7 e = .missing ↔ gap check_42b2fb308f78_7 e :=
  gap_iff check_42b2fb308f78_7 e
example : tests check_42b2fb308f78_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第三十四条（节选）　住宅质量保证书应当列明工程质量监督单位核验的质量等级、保修范围、保修期和保修单位等内容。
登记备案要求
-/
def check_1b968d79ad37_34 : Rule := ⟨"住宅质量保证书", none, "", none, .register, "列明", "工程质量监督单位核验的质量等级、保修范围、保修期和保修单位等内容"⟩
theorem rule_1b968d79ad37_34 (e : Evidence) :
    review check_1b968d79ad37_34 e = .missing ↔ gap check_1b968d79ad37_34 e :=
  gap_iff check_1b968d79ad37_34 e
example : tests check_1b968d79ad37_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第三十七条（节选）　房地产开发企业开发建设的商品房，在依法取得不动产登记证后出租的，应当向市、县（市）房地产开发主管部门登记备案。
登记备案要求
-/
def check_1b968d79ad37_37 : Rule := ⟨"房地产开发企业开发建设的商品房，在依法取得不动产登记证后出租的，", none, "向市、县（市）房地产开发主管部门", none, .register, "登记", "备案"⟩
theorem rule_1b968d79ad37_37 (e : Evidence) :
    review check_1b968d79ad37_37 e = .missing ↔ gap check_1b968d79ad37_37 e :=
  gap_iff check_1b968d79ad37_37 e
example : tests check_1b968d79ad37_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第八条（节选）　经营者应当对学生的健康情况进行登记。
登记备案要求
-/
def check_d3559e3e08d8_8 : Rule := ⟨"经营者", none, "对学生的健康情况", some "进行", .register, "登记", ""⟩
theorem rule_d3559e3e08d8_8 (e : Evidence) :
    review check_d3559e3e08d8_8 e = .missing ↔ gap check_d3559e3e08d8_8 e :=
  gap_iff check_d3559e3e08d8_8 e
example : tests check_d3559e3e08d8_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第三十条（节选）　市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门应当依法公布户外广告设施设置许可证核发、撤销、注销等信息，
公示公开要求
-/
def check_eb1a1ed4a351_30 : Rule := ⟨"市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门", some "依法", "", none, .publish, "公布", "户外广告设施设置许可证核发、撤销、注销等信息"⟩
theorem rule_eb1a1ed4a351_30 (e : Evidence) :
    review check_eb1a1ed4a351_30 e = .missing ↔ gap check_eb1a1ed4a351_30 e :=
  gap_iff check_eb1a1ed4a351_30 e
example : tests check_eb1a1ed4a351_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第二十六条（节选）　市、县（市）区精神文明建设工作机构和有关行政主管部门应当依法记录受到表彰的文明行为信息和受到处罚的不文明行为信息，
登记备案要求
-/
def check_c8cd96b0ebe2_26 : Rule := ⟨"市、县（市）区精神文明建设工作机构和有关行政主管部门", some "依法", "", none, .register, "记录", "受到表彰的文明行为信息和受到处罚的不文明行为信息"⟩
theorem rule_c8cd96b0ebe2_26 (e : Evidence) :
    review check_c8cd96b0ebe2_26 e = .missing ↔ gap check_c8cd96b0ebe2_26 e :=
  gap_iff check_c8cd96b0ebe2_26 e
example : tests check_c8cd96b0ebe2_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第十七条（节选）　在遗产区（保护范围）和缓冲区（建设控制地带）内进行的考古调查、勘探和发掘活动，从事考古发掘的单位应当提前通知西夏陵保护管理机构，
通知告知要求
-/
def check_0214f6837fd9_17 : Rule := ⟨"在遗产区（保护范围）和缓冲区（建设控制地带）内进行的考古调查、勘探和发掘活动，从事考古发掘的单位", some "提前", "", none, .notify, "通知", "西夏陵保护管理机构"⟩
theorem rule_0214f6837fd9_17 (e : Evidence) :
    review check_0214f6837fd9_17 e = .missing ↔ gap check_0214f6837fd9_17 e :=
  gap_iff check_0214f6837fd9_17 e
example : tests check_0214f6837fd9_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
