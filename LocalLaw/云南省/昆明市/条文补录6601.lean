import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十二条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员的代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_2a43a59234a9_62 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员的代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_2a43a59234a9_62 (e : Evidence) :
    review check_2a43a59234a9_62 e = .found ↔ (e check_2a43a59234a9_62).applicable = .yes ∧
      (documented check_2a43a59234a9_62 e check_2a43a59234a9_62.first ∨ documented check_2a43a59234a9_62 e check_2a43a59234a9_62.second) :=
  found_iff check_2a43a59234a9_62 e
example : tests check_2a43a59234a9_62 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第十四条（节选）　专用排水设施和自建排水设施由产权单位或者使用单位负责维护运营。
机关承办候选逐项核对
-/
def check_b731d81dfe0d_14 : Rule :=
  ⟨"专用排水设施和自建排水设施", "产权单位", "使用单位", "负责维护运营"⟩
theorem rule_b731d81dfe0d_14 (e : Evidence) :
    review check_b731d81dfe0d_14 e = .found ↔ (e check_b731d81dfe0d_14).applicable = .yes ∧
      (documented check_b731d81dfe0d_14 e check_b731d81dfe0d_14.first ∨ documented check_b731d81dfe0d_14 e check_b731d81dfe0d_14.second) :=
  found_iff check_b731d81dfe0d_14 e
example : tests check_b731d81dfe0d_14 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第二十一条（节选）　建设单位或者施工单位将工程或者经营权发包给不具备用工主体资格的组织或者自然人，出现拖欠或者克扣劳动者工资的，由建设单位或者施工单位承担工资清偿责任，
机关承办候选逐项核对
-/
def check_3aa9a383fe68_21 : Rule :=
  ⟨"建设单位或者施工单位将工程或者经营权发包给不具备用工主体资格的组织或者自然人，出现拖欠或者克扣劳动者工资的，", "建设单位", "施工单位", "承担工资清偿责任"⟩
theorem rule_3aa9a383fe68_21 (e : Evidence) :
    review check_3aa9a383fe68_21 e = .found ↔ (e check_3aa9a383fe68_21).applicable = .yes ∧
      (documented check_3aa9a383fe68_21 e check_3aa9a383fe68_21.first ∨ documented check_3aa9a383fe68_21 e check_3aa9a383fe68_21.second) :=
  found_iff check_3aa9a383fe68_21 e
example : tests check_3aa9a383fe68_21 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第三十条（节选）　本市国家工作人员在建设区域性国际中心城市中，违反本条例规定，失职渎职、玩忽职守，由监察机关或者上级主管部门按照规定予以处置。
机关承办候选逐项核对
-/
def check_fde551179e24_30 : Rule :=
  ⟨"本市国家工作人员在建设区域性国际中心城市中，违反本条例规定，失职渎职、玩忽职守，", "监察机关", "上级主管部门", "按照规定予以处置"⟩
theorem rule_fde551179e24_30 (e : Evidence) :
    review check_fde551179e24_30 e = .found ↔ (e check_fde551179e24_30).applicable = .yes ∧
      (documented check_fde551179e24_30 e check_fde551179e24_30.first ∨ documented check_fde551179e24_30 e check_fde551179e24_30.second) :=
  found_iff check_fde551179e24_30 e
example : tests check_fde551179e24_30 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第二十二条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处或者有关部门的工作人员违反本条例有关规定的，由同级人民政府或者有关部门给予问责；
机关承办候选逐项核对
-/
def check_b486ba50a4e7_22 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处或者有关部门的工作人员违反本条例有关规定的，", "同级人民政府", "有关部门", "给予问责"⟩
theorem rule_b486ba50a4e7_22 (e : Evidence) :
    review check_b486ba50a4e7_22 e = .found ↔ (e check_b486ba50a4e7_22).applicable = .yes ∧
      (documented check_b486ba50a4e7_22 e check_b486ba50a4e7_22.first ∨ documented check_b486ba50a4e7_22 e check_b486ba50a4e7_22.second) :=
  found_iff check_b486ba50a4e7_22 e
example : tests check_b486ba50a4e7_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第二十六条（节选）　违反其他规定的，由管委会及其工作部门或者相关行政管理部门按照权限和有关法律、法规的规定予以处理。
机关承办候选逐项核对
-/
def check_757eb7f43d28_26 : Rule :=
  ⟨"违反其他规定的，", "管委会及其工作部门", "相关行政管理部门", "按照权限和有关法律、法规的规定予以处理"⟩
theorem rule_757eb7f43d28_26 (e : Evidence) :
    review check_757eb7f43d28_26 e = .found ↔ (e check_757eb7f43d28_26).applicable = .yes ∧
      (documented check_757eb7f43d28_26 e check_757eb7f43d28_26.first ∨ documented check_757eb7f43d28_26 e check_757eb7f43d28_26.second) :=
  found_iff check_757eb7f43d28_26 e
example : tests check_757eb7f43d28_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第三十条（节选）　在高新区内违反有关法律、法规、规章的，由管委会及其工作部门或者相关行政管理部门按照权限依法处理。
机关承办候选逐项核对
-/
def check_6603e1f86389_30 : Rule :=
  ⟨"在高新区内违反有关法律、法规、规章的，", "管委会及其工作部门", "相关行政管理部门", "按照权限依法处理"⟩
theorem rule_6603e1f86389_30 (e : Evidence) :
    review check_6603e1f86389_30 e = .found ↔ (e check_6603e1f86389_30).applicable = .yes ∧
      (documented check_6603e1f86389_30 e check_6603e1f86389_30.first ∨ documented check_6603e1f86389_30 e check_6603e1f86389_30.second) :=
  found_iff check_6603e1f86389_30 e
example : tests check_6603e1f86389_30 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
