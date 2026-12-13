import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第二十四条（节选）　公共汽车客运经营者提供包车服务的，按有关规定办理相关手续。
明列依据与办理记录核对
-/
def check_d63762267307_24 : Rule :=
  ⟨"公共汽车客运经营者提供包车服务的，", .record, .rule, "按有关规定", "办理相关手续"⟩
theorem rule_d63762267307_24 (e : Evidence) :
    review check_d63762267307_24 e = .matched ↔ confirmed check_d63762267307_24 e :=
  matched_iff check_d63762267307_24 e
example : tests check_d63762267307_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第六条（节选）　商务行政管理部门是再生资源回收行业的主管部门，其他有关部门按照各自职责配合做好再生资源回收管理工作。
明列依据与办理记录核对
-/
def check_95439ec4bd5f_6 : Rule :=
  ⟨"商务行政管理部门是再生资源回收行业的主管部门，其他有关部门", .record, .division, "按照各自职责", "配合做好再生资源回收管理工作"⟩
theorem rule_95439ec4bd5f_6 (e : Evidence) :
    review check_95439ec4bd5f_6 e = .matched ↔ confirmed check_95439ec4bd5f_6 e :=
  matched_iff check_95439ec4bd5f_6 e
example : tests check_95439ec4bd5f_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第二十六条（节选）　城市轨道交通建设经营单位按照有关环保标准，采取防噪音、防振动措施，
明列依据与办理记录核对
-/
def check_9fe057337e06_26 : Rule :=
  ⟨"城市轨道交通建设经营单位", .record, .standard, "按照有关环保标准", "采取防噪音、防振动措施"⟩
theorem rule_9fe057337e06_26 (e : Evidence) :
    review check_9fe057337e06_26 e = .matched ↔ confirmed check_9fe057337e06_26 e :=
  matched_iff check_9fe057337e06_26 e
example : tests check_9fe057337e06_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第三十条（节选）　城市道路占用费、城市道路挖掘修复费的收费标准，分别按照云南省财政、价格、住建行政管理部门核定的标准执行，
明列依据与办理记录核对
-/
def check_683f3652a228_30 : Rule :=
  ⟨"城市道路占用费、城市道路挖掘修复费的收费标准，分别", .record, .standard, "按照云南省财政、价格、住建行政管理部门核定的标准", "执行"⟩
theorem rule_683f3652a228_30 (e : Evidence) :
    review check_683f3652a228_30 e = .matched ↔ confirmed check_683f3652a228_30 e :=
  matched_iff check_683f3652a228_30 e
example : tests check_683f3652a228_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第三十四条（节选）　城市古树名木的保护，依照国务院《古树名木保护条例》等有关规定执行。
明列依据与办理记录核对
-/
def check_9068056a7dfd_34 : Rule :=
  ⟨"城市古树名木的保护，", .record, .rule, "依照国务院《古树名木保护条例》等有关规定", "执行"⟩
theorem rule_9068056a7dfd_34 (e : Evidence) :
    review check_9068056a7dfd_34 e = .matched ↔ confirmed check_9068056a7dfd_34 e :=
  matched_iff check_9068056a7dfd_34 e
example : tests check_9068056a7dfd_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第十一条（节选）　按照国家有关规定依法实行排污许可管理的单位和其他生产经营者，
明列依据与办理记录核对
-/
def check_2de1d706e95b_11 : Rule :=
  ⟨"", .record, .rule, "按照国家有关规定", "依法实行排污许可管理的单位和其他生产经营者"⟩
theorem rule_2de1d706e95b_11 (e : Evidence) :
    review check_2de1d706e95b_11 e = .matched ↔ confirmed check_2de1d706e95b_11 e :=
  matched_iff check_2de1d706e95b_11 e
example : tests check_2de1d706e95b_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第十四条（节选）　市人民政府根据实际情况，定期组织有关部门对本市行政区域大气污染来源及其变化趋势进行研究分析，
实际情况和需要核对
-/
def check_2de1d706e95b_14 : Rule :=
  ⟨"市人民政府", .record, .circumstance, "根据实际情况", "定期组织有关部门对本市行政区域大气污染来源及其变化趋势进行研究分析"⟩
theorem rule_2de1d706e95b_14 (e : Evidence) :
    review check_2de1d706e95b_14 e = .matched ↔ confirmed check_2de1d706e95b_14 e :=
  matched_iff check_2de1d706e95b_14 e
example : tests check_2de1d706e95b_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处，按照各自职责开展学校安全相关工作。
明列依据与办理记录核对
-/
def check_fe97ab6ebb28_4 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处，", .record, .division, "按照各自职责", "开展学校安全相关工作"⟩
theorem rule_fe97ab6ebb28_4 (e : Evidence) :
    review check_fe97ab6ebb28_4 e = .matched ↔ confirmed check_fe97ab6ebb28_4 e :=
  matched_iff check_fe97ab6ebb28_4 e
example : tests check_fe97ab6ebb28_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第七条（节选）　市、县（区）人民政府的有关部门，按照各自职责，共同做好清水海的保护工作。
明列依据与办理记录核对
-/
def check_09c65fb6cccb_7 : Rule :=
  ⟨"市、县（区）人民政府的有关部门，", .record, .division, "按照各自职责", "共同做好清水海的保护工作"⟩
theorem rule_09c65fb6cccb_7 (e : Evidence) :
    review check_09c65fb6cccb_7 e = .matched ↔ confirmed check_09c65fb6cccb_7 e :=
  matched_iff check_09c65fb6cccb_7 e
example : tests check_09c65fb6cccb_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第三十三条（节选）　市、县（市、区）人民政府农业农村主管部门根据生猪屠宰质量安全风险监测结果和国务院农业农村主管部门的规定，加强对生猪定点屠宰厂（场）质量安全管理状况的监督检查。
明列依据与办理记录核对
-/
def check_a2b58e7ec9d4_33 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门", .record, .rule, "根据生猪屠宰质量安全风险监测结果和国务院农业农村主管部门的规定", "加强对生猪定点屠宰厂（场）质量安全管理状况的监督检查"⟩
theorem rule_a2b58e7ec9d4_33 (e : Evidence) :
    review check_a2b58e7ec9d4_33 e = .matched ↔ confirmed check_a2b58e7ec9d4_33 e :=
  matched_iff check_a2b58e7ec9d4_33 e
example : tests check_a2b58e7ec9d4_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第十四条（节选）　在度假区内投资创业的单位和个人，按照国家、省、市和度假区的规定享受政策优惠。
明列依据与办理记录核对
-/
def check_673143c14a88_14 : Rule :=
  ⟨"在度假区内投资创业的单位和个人，", .record, .rule, "按照国家、省、市和度假区的规定", "享受政策优惠"⟩
theorem rule_673143c14a88_14 (e : Evidence) :
    review check_673143c14a88_14 e = .matched ↔ confirmed check_673143c14a88_14 e :=
  matched_iff check_673143c14a88_14 e
example : tests check_673143c14a88_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第十七条（节选）　国内外投资者在经开区投资，按规定享受国家、省、市和经开区的优惠政策。
明列依据与办理记录核对
-/
def check_757eb7f43d28_17 : Rule :=
  ⟨"国内外投资者在经开区投资，", .record, .rule, "按规定", "享受国家、省、市和经开区的优惠政策"⟩
theorem rule_757eb7f43d28_17 (e : Evidence) :
    review check_757eb7f43d28_17 e = .matched ↔ confirmed check_757eb7f43d28_17 e :=
  matched_iff check_757eb7f43d28_17 e
example : tests check_757eb7f43d28_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
