import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第四十三条（节选）　代表活动经费专款专用，由市人民代表大会常务委员会代表工作部门统一管理，
办理管理主体
-/
def check_271db2382d6f_43 : Rule := ⟨"代表活动经费专款专用，", "市人民代表大会常务委员会代表工作部门", .administer, "统一管理", false, false⟩
theorem rule_271db2382d6f_43 (e : Evidence) :
    review check_271db2382d6f_43 e = .missing ↔ gap check_271db2382d6f_43 e :=
  gap_iff check_271db2382d6f_43 e
example : tests check_271db2382d6f_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第八条（节选）　常务委员会每届任期的最后一年由常务委员会主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_6d9f1df4566d_8 : Rule := ⟨"常务委员会每届任期的最后一年", "常务委员会主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_6d9f1df4566d_8 (e : Evidence) :
    review check_6d9f1df4566d_8 e = .missing ↔ gap check_6d9f1df4566d_8 e :=
  gap_iff check_6d9f1df4566d_8 e
example : tests check_6d9f1df4566d_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第六十二条（节选）　需要提请常务委员会审议的评估报告，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_6d9f1df4566d_62 : Rule := ⟨"需要提请常务委员会审议的评估报告，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_6d9f1df4566d_62 (e : Evidence) :
    review check_6d9f1df4566d_62 e = .missing ↔ gap check_6d9f1df4566d_62 e :=
  gap_iff check_6d9f1df4566d_62 e
example : tests check_6d9f1df4566d_62 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第五条（节选）　常务委员会会议召开的日期由主任会议决定。
决定审批主体
-/
def check_225dcff0277c_5 : Rule := ⟨"常务委员会会议召开的日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_225dcff0277c_5 (e : Evidence) :
    review check_225dcff0277c_5 e = .missing ↔ gap check_225dcff0277c_5 e :=
  gap_iff check_225dcff0277c_5 e
example : tests check_225dcff0277c_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第七条（节选）　常务委员会会议议程草案、举行会议的时间，由主任会议拟定，
制定编制主体
-/
def check_225dcff0277c_7 : Rule := ⟨"常务委员会会议议程草案、举行会议的时间，", "主任会议", .prepare, "拟定", false, false⟩
theorem rule_225dcff0277c_7 (e : Evidence) :
    review check_225dcff0277c_7 e = .missing ↔ gap check_225dcff0277c_7 e :=
  gap_iff check_225dcff0277c_7 e
example : tests check_225dcff0277c_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五条（节选）　会议召开日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_c55ad1cb84af_5 : Rule := ⟨"会议召开日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_c55ad1cb84af_5 (e : Evidence) :
    review check_c55ad1cb84af_5 e = .missing ↔ gap check_c55ad1cb84af_5 e :=
  gap_iff check_c55ad1cb84af_5 e
example : tests check_c55ad1cb84af_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第二十九条（节选）　大会全体会议通过的议案，由有关机关实施。
组织实施主体
-/
def check_c55ad1cb84af_29 : Rule := ⟨"大会全体会议通过的议案，", "有关机关", .organize, "实施", false, false⟩
theorem rule_c55ad1cb84af_29 (e : Evidence) :
    review check_c55ad1cb84af_29 e = .missing ↔ gap check_c55ad1cb84af_29 e :=
  gap_iff check_c55ad1cb84af_29 e
example : tests check_c55ad1cb84af_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第三十九条（节选）　大会对各项报告的决议草案经主席团讨论，由各代表团审议。
决定审批主体
-/
def check_c55ad1cb84af_39 : Rule := ⟨"大会对各项报告的决议草案经主席团讨论，", "各代表团", .decide, "审议", false, false⟩
theorem rule_c55ad1cb84af_39 (e : Evidence) :
    review check_c55ad1cb84af_39 e = .missing ↔ gap check_c55ad1cb84af_39 e :=
  gap_iff check_c55ad1cb84af_39 e
example : tests check_c55ad1cb84af_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第二十九条（节选）　物业管理委员会是业主大会、业主委员会成立之前的过渡性临时机构，由乡镇人民政府、街道办事处负责组建。
办理管理主体
-/
def check_09efb66b2d87_29 : Rule := ⟨"物业管理委员会是业主大会、业主委员会成立之前的过渡性临时机构，", "乡镇人民政府、街道办事处", .administer, "负责组建", false, false⟩
theorem rule_09efb66b2d87_29 (e : Evidence) :
    review check_09efb66b2d87_29 e = .missing ↔ gap check_09efb66b2d87_29 e :=
  gap_iff check_09efb66b2d87_29 e
example : tests check_09efb66b2d87_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第十一条（节选）　政府举办的中小学、幼儿园，建设资金由市、区人民政府负责筹措，
办理管理主体
-/
def check_c2c3829f3f39_11 : Rule := ⟨"政府举办的中小学、幼儿园，建设资金", "市、区人民政府", .administer, "负责筹措", false, false⟩
theorem rule_c2c3829f3f39_11 (e : Evidence) :
    review check_c2c3829f3f39_11 e = .missing ↔ gap check_c2c3829f3f39_11 e :=
  gap_iff check_c2c3829f3f39_11 e
example : tests check_c2c3829f3f39_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第二十五条（节选）　无户外总表井的，以公共输配水主干管线与支线的碰头点为分界点，分界点以前的供水设施由供水企业承担维修、养护、更换责任；
办理管理主体
-/
def check_b3d531296679_25 : Rule := ⟨"无户外总表井的，以公共输配水主干管线与支线的碰头点为分界点，分界点以前的供水设施", "供水企业", .administer, "承担维修、养护、更换责任", false, false⟩
theorem rule_b3d531296679_25 (e : Evidence) :
    review check_b3d531296679_25 e = .missing ↔ gap check_b3d531296679_25 e :=
  gap_iff check_b3d531296679_25 e
example : tests check_b3d531296679_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第六条（节选）　经批准的供热专项规划，确需修改变更的，由变更单位提出申请，
制定编制主体
-/
def check_56ef24c27cfe_6 : Rule := ⟨"经批准的供热专项规划，确需修改变更的，", "变更单位", .prepare, "提出申请", false, false⟩
theorem rule_56ef24c27cfe_6 (e : Evidence) :
    review check_56ef24c27cfe_6 e = .missing ↔ gap check_56ef24c27cfe_6 e :=
  gap_iff check_56ef24c27cfe_6 e
example : tests check_56ef24c27cfe_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第三十四条（节选）　上述树木由市人民政府古树名木行政主管部门组织认定，
组织实施主体
-/
def check_e4c762e9c138_34 : Rule := ⟨"上述树木", "市人民政府古树名木行政主管部门", .organize, "组织认定", false, false⟩
theorem rule_e4c762e9c138_34 (e : Evidence) :
    review check_e4c762e9c138_34 e = .missing ↔ gap check_e4c762e9c138_34 e :=
  gap_iff check_e4c762e9c138_34 e
example : tests check_e4c762e9c138_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第九条（节选）　经营权的公开和期限制度由市人民政府另行制定。
制定编制主体
-/
def check_36f1bc958b6e_9 : Rule := ⟨"经营权的公开和期限制度", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_36f1bc958b6e_9 (e : Evidence) :
    review check_36f1bc958b6e_9 e = .missing ↔ gap check_36f1bc958b6e_9 e :=
  gap_iff check_36f1bc958b6e_9 e
example : tests check_36f1bc958b6e_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第二十七条（节选）　房屋产权证书由旗县级人民政府颁发。
办理管理主体
-/
def check_5da3b8f500b4_27 : Rule := ⟨"房屋产权证书", "旗县级人民政府", .administer, "颁发", false, false⟩
theorem rule_5da3b8f500b4_27 (e : Evidence) :
    review check_5da3b8f500b4_27 e = .missing ↔ gap check_5da3b8f500b4_27 e :=
  gap_iff check_5da3b8f500b4_27 e
example : tests check_5da3b8f500b4_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第十八条（节选）　旗县区、乡镇（街道）、村（社区）的地下水保护与管理责任人由旗县区人民政府组织确定。
组织实施主体
-/
def check_254c8a2a0995_18 : Rule := ⟨"旗县区、乡镇（街道）、村（社区）的地下水保护与管理责任人", "旗县区人民政府", .organize, "组织确定", false, false⟩
theorem rule_254c8a2a0995_18 (e : Evidence) :
    review check_254c8a2a0995_18 e = .missing ↔ gap check_254c8a2a0995_18 e :=
  gap_iff check_254c8a2a0995_18 e
example : tests check_254c8a2a0995_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第十七条（节选）　符合国家规定条件的燃气经营者，由市和旗、县、区人民政府燃气管理部门依法核发《燃气经营许可证》。
办理管理主体
-/
def check_88d370355f8e_17 : Rule := ⟨"符合国家规定条件的燃气经营者，", "市和旗、县、区人民政府燃气管理部门", .administer, "核发《燃气经营许可证》", true, false⟩
theorem rule_88d370355f8e_17 (e : Evidence) :
    review check_88d370355f8e_17 e = .missing ↔ gap check_88d370355f8e_17 e :=
  gap_iff check_88d370355f8e_17 e
example : tests check_88d370355f8e_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十八条（节选）　已经投入使用的建设项目未使用节水设施和节水器具的，由市人民政府制定办法逐步限期更新使用节水设施和节水器具。
制定编制主体
-/
def check_f1a076bad943_18 : Rule := ⟨"已经投入使用的建设项目未使用节水设施和节水器具的，", "市人民政府", .prepare, "制定办法逐步限期更新使用节水设施和节水器具", false, false⟩
theorem rule_f1a076bad943_18 (e : Evidence) :
    review check_f1a076bad943_18 e = .missing ↔ gap check_f1a076bad943_18 e :=
  gap_iff check_f1a076bad943_18 e
example : tests check_f1a076bad943_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十五条（节选）　合同节水管理办法由市人民政府制定。
制定编制主体
-/
def check_f1a076bad943_25 : Rule := ⟨"合同节水管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f1a076bad943_25 (e : Evidence) :
    review check_f1a076bad943_25 e = .missing ↔ gap check_f1a076bad943_25 e :=
  gap_iff check_f1a076bad943_25 e
example : tests check_f1a076bad943_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
