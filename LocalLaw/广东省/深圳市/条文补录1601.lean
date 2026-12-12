import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第四十条（节选）　市、区人民政府应当建立对用人单位工资支付监控、工资支付信用信息等监督检查制度。
建立或设立事项
-/
def check_6ddc9235b69d_40 : Rule := ⟨.establish, "市、区人民政府", "对用人单位工资支付监控、工资支付信用信息等监督检查制度"⟩
theorem rule_6ddc9235b69d_40 (e : Evidence) :
    review check_6ddc9235b69d_40 e = .missing ↔ gap check_6ddc9235b69d_40 e :=
  gap_iff check_6ddc9235b69d_40 e
example : tests check_6ddc9235b69d_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第四十八条（节选）　学校为学生提供住宿的，应当制定住宿管理制度，
制定文件
-/
def check_63f3a9233628_48 : Rule := ⟨.formulate, "学校为学生提供住宿的，", "住宿管理制度"⟩
theorem rule_63f3a9233628_48 (e : Evidence) :
    review check_63f3a9233628_48 e = .missing ↔ gap check_63f3a9233628_48 e :=
  gap_iff check_63f3a9233628_48 e
example : tests check_63f3a9233628_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第十八条（节选）　市、区安全管理委员会应当建立和完善安全管理公共信息平台，
建立与健全事项
-/
def check_622b7411ad0a_18 : Rule := ⟨.both, "市、区安全管理委员会", "安全管理公共信息平台"⟩
theorem rule_622b7411ad0a_18 (e : Evidence) :
    review check_622b7411ad0a_18 e = .missing ↔ gap check_622b7411ad0a_18 e :=
  gap_iff check_622b7411ad0a_18 e
example : tests check_622b7411ad0a_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第二十八条（节选）　生产经营单位是安全生产责任主体，应当建立健全事故隐患排查、治理和防控制度，
建立与健全事项
-/
def check_622b7411ad0a_28 : Rule := ⟨.both, "生产经营单位是安全生产责任主体，", "事故隐患排查、治理和防控制度"⟩
theorem rule_622b7411ad0a_28 (e : Evidence) :
    review check_622b7411ad0a_28 e = .missing ↔ gap check_622b7411ad0a_28 e :=
  gap_iff check_622b7411ad0a_28 e
example : tests check_622b7411ad0a_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第五十四条（节选）　本办法规定罚款处罚的，市相关部门应当制定具体处罚办法，
制定文件
-/
def check_e0607738a13c_54 : Rule := ⟨.formulate, "本办法规定罚款处罚的，市相关部门", "具体处罚办法"⟩
theorem rule_e0607738a13c_54 (e : Evidence) :
    review check_e0607738a13c_54 e = .missing ↔ gap check_e0607738a13c_54 e :=
  gap_iff check_e0607738a13c_54 e
example : tests check_e0607738a13c_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第三十二条（节选）　各级工会应当建立劳动法律、法规执行监督组织和劳动保护监督检查组织，
建立或设立事项
-/
def check_9e380eab44db_32 : Rule := ⟨.establish, "各级工会", "劳动法律、法规执行监督组织和劳动保护监督检查组织"⟩
theorem rule_9e380eab44db_32 (e : Evidence) :
    review check_9e380eab44db_32 e = .missing ↔ gap check_9e380eab44db_32 e :=
  gap_iff check_9e380eab44db_32 e
example : tests check_9e380eab44db_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第五条（节选）　市、区人大常委会应当制定年度执法检查计划。
制定文件
-/
def check_8fc50242d53c_5 : Rule := ⟨.formulate, "市、区人大常委会", "年度执法检查计划"⟩
theorem rule_8fc50242d53c_5 (e : Evidence) :
    review check_8fc50242d53c_5 e = .missing ↔ gap check_8fc50242d53c_5 e :=
  gap_iff check_8fc50242d53c_5 e
example : tests check_8fc50242d53c_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第五十条（节选）　开展辅助性法律援助的法律援助机构应当设立专用账户，
建立或设立事项
-/
def check_f5ff2b8418a7_50 : Rule := ⟨.establish, "开展辅助性法律援助的法律援助机构", "专用账户"⟩
theorem rule_f5ff2b8418a7_50 (e : Evidence) :
    review check_f5ff2b8418a7_50 e = .missing ↔ gap check_f5ff2b8418a7_50 e :=
  gap_iff check_f5ff2b8418a7_50 e
example : tests check_f5ff2b8418a7_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二十八条（节选）　单位用户应当建立节约用水管理制度，
建立或设立事项
-/
def check_cbe905faf8ac_28 : Rule := ⟨.establish, "单位用户", "节约用水管理制度"⟩
theorem rule_cbe905faf8ac_28 (e : Evidence) :
    review check_cbe905faf8ac_28 e = .missing ↔ gap check_cbe905faf8ac_28 e :=
  gap_iff check_cbe905faf8ac_28 e
example : tests check_cbe905faf8ac_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第二十六条（节选）　已投入运行的燃煤电厂，应当将粉煤灰综合利用优先列入企业技术改造计划。
纳入或列入事项
-/
def check_b8df6aa54308_26 : Rule := ⟨.includeIn "企业技术改造计划", "已投入运行的燃煤电厂，", "粉煤灰综合利用优先"⟩
theorem rule_b8df6aa54308_26 (e : Evidence) :
    review check_b8df6aa54308_26 e = .missing ↔ gap check_b8df6aa54308_26 e :=
  gap_iff check_b8df6aa54308_26 e
example : tests check_b8df6aa54308_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第三十五条（节选）　市、区人民政府应当制定鼓励、扶持资源综合利用的优惠政策。
制定文件
-/
def check_b8df6aa54308_35 : Rule := ⟨.formulate, "市、区人民政府", "鼓励、扶持资源综合利用的优惠政策"⟩
theorem rule_b8df6aa54308_35 (e : Evidence) :
    review check_b8df6aa54308_35 e = .missing ↔ gap check_b8df6aa54308_35 e :=
  gap_iff check_b8df6aa54308_35 e
example : tests check_b8df6aa54308_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第七条（节选）　农药、化肥、饲料等农业投入品经营者应当建立限制使用的农业投入品经营台账，
建立或设立事项
-/
def check_cff8faa8eba1_7 : Rule := ⟨.establish, "农药、化肥、饲料等农业投入品经营者", "限制使用的农业投入品经营台账"⟩
theorem rule_cff8faa8eba1_7 (e : Evidence) :
    review check_cff8faa8eba1_7 e = .missing ↔ gap check_cff8faa8eba1_7 e :=
  gap_iff check_cff8faa8eba1_7 e
example : tests check_cff8faa8eba1_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
