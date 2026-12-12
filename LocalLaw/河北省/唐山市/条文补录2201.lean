import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第二十八条（节选）　在主次干道、大型商场、公共卫生间等公共服务设施附近适当区域，不影响道路通行的前提下，由市、县级人民政府组织有关部门合理设置标志、标线及停车位，
组织实施主体
-/
def check_339beb2e424b_28 : Rule := ⟨"在主次干道、大型商场、公共卫生间等公共服务设施附近适当区域，不影响道路通行的前提下，", "市、县级人民政府", .organize, "组织有关部门合理设置标志、标线及停车位", false, false⟩
theorem rule_339beb2e424b_28 (e : Evidence) :
    review check_339beb2e424b_28 e = .missing ↔ gap check_339beb2e424b_28 e :=
  gap_iff check_339beb2e424b_28 e
example : tests check_339beb2e424b_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第四十三条（节选）　出租汽车服务规范、车辆类型、车容车貌、专用设施以及年度审验制度，由市、县级人民政府交通运输主管部门制定。
制定编制主体
-/
def check_339beb2e424b_43 : Rule := ⟨"出租汽车服务规范、车辆类型、车容车貌、专用设施以及年度审验制度，", "市、县级人民政府交通运输主管部门", .prepare, "制定", false, false⟩
theorem rule_339beb2e424b_43 (e : Evidence) :
    review check_339beb2e424b_43 e = .missing ↔ gap check_339beb2e424b_43 e :=
  gap_iff check_339beb2e424b_43 e
example : tests check_339beb2e424b_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第十七条（节选）　城镇道、路、街、巷、桥梁等地名标志由民政部门负责设置和管理，
办理管理主体
-/
def check_314aa3062457_17 : Rule := ⟨"城镇道、路、街、巷、桥梁等地名标志", "民政部门", .administer, "负责设置和管理", false, false⟩
theorem rule_314aa3062457_17 (e : Evidence) :
    review check_314aa3062457_17 e = .missing ↔ gap check_314aa3062457_17 e :=
  gap_iff check_314aa3062457_17 e
example : tests check_314aa3062457_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第八条（节选）　立法规划和立法计划的编制和督促落实由常委会法制工作机构具体负责。
办理管理主体
-/
def check_f42f8f9dbd44_8 : Rule := ⟨"立法规划和立法计划的编制和督促落实", "常委会法制工作机构", .administer, "具体负责", false, false⟩
theorem rule_f42f8f9dbd44_8 (e : Evidence) :
    review check_f42f8f9dbd44_8 e = .missing ↔ gap check_f42f8f9dbd44_8 e :=
  gap_iff check_f42f8f9dbd44_8 e
example : tests check_f42f8f9dbd44_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十三条（节选）　根据本市实际需要确需调整的，由常委会法制工作机构提出意见，
制定编制主体
-/
def check_f42f8f9dbd44_13 : Rule := ⟨"根据本市实际需要确需调整的，", "常委会法制工作机构", .prepare, "提出意见", false, false⟩
theorem rule_f42f8f9dbd44_13 (e : Evidence) :
    review check_f42f8f9dbd44_13 e = .missing ↔ gap check_f42f8f9dbd44_13 e :=
  gap_iff check_f42f8f9dbd44_13 e
example : tests check_f42f8f9dbd44_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第四条（节选）　城乡规划委员会的工作职责、审议制度，由本级人民政府确定。
决定审批主体
-/
def check_67ab0d795a1d_4 : Rule := ⟨"城乡规划委员会的工作职责、审议制度，", "本级人民政府", .decide, "确定", false, false⟩
theorem rule_67ab0d795a1d_4 (e : Evidence) :
    review check_67ab0d795a1d_4 e = .missing ↔ gap check_67ab0d795a1d_4 e :=
  gap_iff check_67ab0d795a1d_4 e
example : tests check_67ab0d795a1d_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第十四条（节选）　县级市城市总体规划由县级市人民政府组织编制，
组织实施主体
-/
def check_67ab0d795a1d_14 : Rule := ⟨"县级市城市总体规划", "县级市人民政府", .organize, "组织编制", false, false⟩
theorem rule_67ab0d795a1d_14 (e : Evidence) :
    review check_67ab0d795a1d_14 e = .missing ↔ gap check_67ab0d795a1d_14 e :=
  gap_iff check_67ab0d795a1d_14 e
example : tests check_67ab0d795a1d_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第三十七条（节选）　城市市政消火栓、消防水鹤由消防部门负责测试，
办理管理主体
-/
def check_8f7c494d0a49_37 : Rule := ⟨"城市市政消火栓、消防水鹤", "消防部门", .administer, "负责测试", false, false⟩
theorem rule_8f7c494d0a49_37 (e : Evidence) :
    review check_8f7c494d0a49_37 e = .missing ↔ gap check_8f7c494d0a49_37 e :=
  gap_iff check_8f7c494d0a49_37 e
example : tests check_8f7c494d0a49_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第十一条（节选）　居住区实行物业管理的，由物业服务企业负责；
办理管理主体
-/
def check_2c9bd2872cb0_11 : Rule := ⟨"居住区实行物业管理的，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_2c9bd2872cb0_11 (e : Evidence) :
    review check_2c9bd2872cb0_11 e = .missing ↔ gap check_2c9bd2872cb0_11 e :=
  gap_iff check_2c9bd2872cb0_11 e
example : tests check_2c9bd2872cb0_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第十七条（节选）　工业遗产标识由工业和信息化主管部门发布。
公告发布主体
-/
def check_ea45c1d5c9d0_17 : Rule := ⟨"工业遗产标识", "工业和信息化主管部门", .publish, "发布", false, false⟩
theorem rule_ea45c1d5c9d0_17 (e : Evidence) :
    review check_ea45c1d5c9d0_17 e = .missing ↔ gap check_ea45c1d5c9d0_17 e :=
  gap_iff check_ea45c1d5c9d0_17 e
example : tests check_ea45c1d5c9d0_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第七条（节选）　具体办法由市志愿服务指导委员会制定。
制定编制主体
-/
def check_871dc37d252a_7 : Rule := ⟨"具体办法", "市志愿服务指导委员会", .prepare, "制定", false, false⟩
theorem rule_871dc37d252a_7 (e : Evidence) :
    review check_871dc37d252a_7 e = .missing ↔ gap check_871dc37d252a_7 e :=
  gap_iff check_871dc37d252a_7 e
example : tests check_871dc37d252a_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第五条（节选）　本市实行商品房预售资金监管制度和存量房交易资金自愿托管制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_988c0010ec3c_5 : Rule := ⟨"本市实行商品房预售资金监管制度和存量房交易资金自愿托管制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_988c0010ec3c_5 (e : Evidence) :
    review check_988c0010ec3c_5 e = .missing ↔ gap check_988c0010ec3c_5 e :=
  gap_iff check_988c0010ec3c_5 e
example : tests check_988c0010ec3c_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第十八条（节选）　建设单位移交供水、供电、供气、供热、通信等共用设施设备后，由相关专业单位依法承担物业管理区域内相关管线和设施设备维修、养护责任；
办理管理主体
-/
def check_25c00395baee_18 : Rule := ⟨"建设单位移交供水、供电、供气、供热、通信等共用设施设备后，", "相关专业单位", .administer, "承担物业管理区域内相关管线和设施设备维修、养护责任", true, false⟩
theorem rule_25c00395baee_18 (e : Evidence) :
    review check_25c00395baee_18 e = .missing ↔ gap check_25c00395baee_18 e :=
  gap_iff check_25c00395baee_18 e
example : tests check_25c00395baee_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第十六条（节选）　行业、区域工资集体协商中企业方代表包括正式代表和列席代表，由行业、区域企业代表组织确定。
决定审批主体
-/
def check_eebbfd0624f9_16 : Rule := ⟨"行业、区域工资集体协商中企业方代表包括正式代表和列席代表，", "行业、区域企业代表组织", .decide, "确定", false, false⟩
theorem rule_eebbfd0624f9_16 (e : Evidence) :
    review check_eebbfd0624f9_16 e = .missing ↔ gap check_eebbfd0624f9_16 e :=
  gap_iff check_eebbfd0624f9_16 e
example : tests check_eebbfd0624f9_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第八条（节选）　保护区的划定和调整，由市、县级人民政府提出方案，
制定编制主体
-/
def check_481b91635ff2_8 : Rule := ⟨"保护区的划定和调整，", "市、县级人民政府", .prepare, "提出方案", false, false⟩
theorem rule_481b91635ff2_8 (e : Evidence) :
    review check_481b91635ff2_8 e = .missing ↔ gap check_481b91635ff2_8 e :=
  gap_iff check_481b91635ff2_8 e
example : tests check_481b91635ff2_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
