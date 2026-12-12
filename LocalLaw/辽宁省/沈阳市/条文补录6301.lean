import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第十七条（节选）　新建公路和公路改线、改建、扩建，建设单位应当按照管理权限，在公路交付使用时将有关资料移交交通行政主管部门。
明示办理依据核对
-/
def check_1dd93ce1ee1b_17 : Rule :=
  ⟨"新建公路和公路改线、改建、扩建，建设单位应当", false, "按照管理权限", "在公路交付使用时将有关资料移交交通行政主管部门", .power, false⟩
theorem rule_1dd93ce1ee1b_17 (e : Evidence) :
    review check_1dd93ce1ee1b_17 e = .met ↔ observed check_1dd93ce1ee1b_17 e :=
  met_iff check_1dd93ce1ee1b_17 e
example : tests check_1dd93ce1ee1b_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第二十四条（节选）　在公路两侧建筑控制区内，需要埋设管线、电缆等设施的，应当按照管理权限，经交通行政主管部门批准。
明示办理依据核对
-/
def check_1dd93ce1ee1b_24 : Rule :=
  ⟨"在公路两侧建筑控制区内，需要埋设管线、电缆等设施的，应当", false, "按照管理权限", "经交通行政主管部门批准", .power, false⟩
theorem rule_1dd93ce1ee1b_24 (e : Evidence) :
    review check_1dd93ce1ee1b_24 e = .met ↔ observed check_1dd93ce1ee1b_24 e :=
  met_iff check_1dd93ce1ee1b_24 e
example : tests check_1dd93ce1ee1b_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三十八条（节选）　城乡规划主管部门或者其他有关部门对举报或者控告，应当按照规定予以受理、进行核查、处理，
明示办理依据核对
-/
def check_3b41a35a9a30_38 : Rule :=
  ⟨"城乡规划主管部门或者其他有关部门对举报或者控告，应当", false, "按照规定", "予以受理、进行核查、处理", .rules, false⟩
theorem rule_3b41a35a9a30_38 (e : Evidence) :
    review check_3b41a35a9a30_38 e = .met ↔ observed check_3b41a35a9a30_38 e :=
  met_iff check_3b41a35a9a30_38 e
example : tests check_3b41a35a9a30_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十五条（节选）　公共汽车客运设施管理单位应当按照规定定期检查、养护和维修公共汽车客运设施，
明示办理依据核对
-/
def check_d2495461dbe2_15 : Rule :=
  ⟨"公共汽车客运设施管理单位应当", false, "按照规定", "定期检查、养护和维修公共汽车客运设施", .rules, false⟩
theorem rule_d2495461dbe2_15 (e : Evidence) :
    review check_d2495461dbe2_15 e = .met ↔ observed check_d2495461dbe2_15 e :=
  met_iff check_d2495461dbe2_15 e
example : tests check_d2495461dbe2_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第二十条（节选）　建设单位被撤销或者注销时，其建设工程档案应当按照规定向有关单位，
明示办理依据核对
-/
def check_0567c9cbefc0_20 : Rule :=
  ⟨"建设单位被撤销或者注销时，其建设工程档案应当", false, "按照规定", "向有关单位", .rules, false⟩
theorem rule_0567c9cbefc0_20 (e : Evidence) :
    review check_0567c9cbefc0_20 e = .met ↔ observed check_0567c9cbefc0_20 e :=
  met_iff check_0567c9cbefc0_20 e
example : tests check_0567c9cbefc0_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第二十八条（节选）　市和区、县（市）建设主管部门应当按照各自职责，通过信用管理平台对建筑市场主体信用信息进行认定、采集和公开，
明示办理依据核对
-/
def check_8c80b917b285_28 : Rule :=
  ⟨"市和区、县（市）建设主管部门应当", false, "按照各自职责", "通过信用管理平台对建筑市场主体信用信息进行认定、采集和公开", .division, false⟩
theorem rule_8c80b917b285_28 (e : Evidence) :
    review check_8c80b917b285_28 e = .met ↔ observed check_8c80b917b285_28 e :=
  met_iff check_8c80b917b285_28 e
example : tests check_8c80b917b285_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
