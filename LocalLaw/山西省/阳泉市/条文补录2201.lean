import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第二十五条（节选）　成立业主委员会的，由业主委员会提出使用申请，
制定编制主体
-/
def check_28d1f0f418bf_25 : Rule := ⟨"成立业主委员会的，", "业主委员会", .prepare, "提出使用申请", false, false⟩
theorem rule_28d1f0f418bf_25 (e : Evidence) :
    review check_28d1f0f418bf_25 e = .missing ↔ gap check_28d1f0f418bf_25 e :=
  gap_iff check_28d1f0f418bf_25 e
example : tests check_28d1f0f418bf_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第十八条（节选）　市人民政府提出的法规案，由市人民政府有关部门负责起草。
办理管理主体
-/
def check_88a1a68cbcbc_18 : Rule := ⟨"市人民政府提出的法规案，", "市人民政府有关部门", .administer, "负责起草", false, false⟩
theorem rule_88a1a68cbcbc_18 (e : Evidence) :
    review check_88a1a68cbcbc_18 e = .missing ↔ gap check_88a1a68cbcbc_18 e :=
  gap_iff check_88a1a68cbcbc_18 e
example : tests check_88a1a68cbcbc_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第十三条（节选）　分装计量设施确有困难的，由城市供水单位确定用水比例，
决定审批主体
-/
def check_f00cbfab531b_13 : Rule := ⟨"分装计量设施确有困难的，", "城市供水单位", .decide, "确定用水比例", false, false⟩
theorem rule_f00cbfab531b_13 (e : Evidence) :
    review check_f00cbfab531b_13 e = .missing ↔ gap check_f00cbfab531b_13 e :=
  gap_iff check_f00cbfab531b_13 e
example : tests check_f00cbfab531b_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第三十二条（节选）　砍伐、移植城市道路、公共绿地的树木不满五十株的，由市、县（区）行政审批服务管理部门批准；
决定审批主体
-/
def check_6b9dbf899700_32 : Rule := ⟨"砍伐、移植城市道路、公共绿地的树木不满五十株的，", "市、县（区）行政审批服务管理部门", .decide, "批准", false, false⟩
theorem rule_6b9dbf899700_32 (e : Evidence) :
    review check_6b9dbf899700_32 e = .missing ↔ gap check_6b9dbf899700_32 e :=
  gap_iff check_6b9dbf899700_32 e
example : tests check_6b9dbf899700_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第十三条（节选）　保护责任人不明确的，由市、县（区）人民政府文化和旅游行政主管部门确定。
决定审批主体
-/
def check_c71f2b232db9_13 : Rule := ⟨"保护责任人不明确的，", "市、县（区）人民政府文化和旅游行政主管部门", .decide, "确定", false, false⟩
theorem rule_c71f2b232db9_13 (e : Evidence) :
    review check_c71f2b232db9_13 e = .missing ↔ gap check_c71f2b232db9_13 e :=
  gap_iff check_c71f2b232db9_13 e
example : tests check_c71f2b232db9_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第二十二条（节选）　本市城市建筑工程材料和垃圾运输车辆的管理，依法实行许可制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_aaa2613985c0_22 : Rule := ⟨"本市城市建筑工程材料和垃圾运输车辆的管理，依法实行许可制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_aaa2613985c0_22 (e : Evidence) :
    review check_aaa2613985c0_22 e = .missing ↔ gap check_aaa2613985c0_22 e :=
  gap_iff check_aaa2613985c0_22 e
example : tests check_aaa2613985c0_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第三十三条（节选）　本市实行机动车轻微道路交通事故快处快赔制度、道路交通事故肇事逃逸举报奖励制度、道路交通事故受伤人员快速救治制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_aaa2613985c0_33 : Rule := ⟨"本市实行机动车轻微道路交通事故快处快赔制度、道路交通事故肇事逃逸举报奖励制度、道路交通事故受伤人员快速救治制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_aaa2613985c0_33 (e : Evidence) :
    review check_aaa2613985c0_33 e = .missing ↔ gap check_aaa2613985c0_33 e :=
  gap_iff check_aaa2613985c0_33 e
example : tests check_aaa2613985c0_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第十二条（节选）　新建建筑配套建设和既有建筑补建集中供热设施，由建设单位承担建设费用。
办理管理主体
-/
def check_574e8e95fe28_12 : Rule := ⟨"新建建筑配套建设和既有建筑补建集中供热设施，", "建设单位", .administer, "承担建设费用", false, false⟩
theorem rule_574e8e95fe28_12 (e : Evidence) :
    review check_574e8e95fe28_12 e = .missing ↔ gap check_574e8e95fe28_12 e :=
  gap_iff check_574e8e95fe28_12 e
example : tests check_574e8e95fe28_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
