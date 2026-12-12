import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第四十条（节选）　违反本条例规定，擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施和供热安全警示识别标志的，由供热行政主管部门责令限期改正；
限期指令核对
-/
def check_320040013689_40 : Rule := ⟨"违反本条例规定，擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施和供热安全警示识别标志的", "供热行政主管部门", "", .deadline, "改正"⟩
theorem rule_320040013689_40 (e : Evidence) :
    review check_320040013689_40 e = .matched ↔ matched check_320040013689_40 e :=
  matched_iff check_320040013689_40 e
example : tests check_320040013689_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第三十八条（节选）　违反本条例第十二条规定，新建建设项目附属绿化用地面积未达到规定标准的，由城乡规划行政主管部门责令限期改正；
限期指令核对
-/
def check_b6151985deb4_38 : Rule := ⟨"违反本条例第十二条规定，新建建设项目附属绿化用地面积未达到规定标准的", "城乡规划行政主管部门", "", .deadline, "改正"⟩
theorem rule_b6151985deb4_38 (e : Evidence) :
    review check_b6151985deb4_38 e = .matched ↔ matched check_b6151985deb4_38 e :=
  matched_iff check_b6151985deb4_38 e
example : tests check_b6151985deb4_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第三十五条（节选）　违反本条例规定，建设工程施工、建（构）筑物拆除、道路与管线施工、绿化建设和养护作业未采取相应防尘措施的，由城市管理综合行政执法等主管部门责令限期改正，
限期指令核对
-/
def check_d40a66d9fc36_35 : Rule := ⟨"违反本条例规定，建设工程施工、建（构）筑物拆除、道路与管线施工、绿化建设和养护作业未采取相应防尘措施的", "城市管理综合行政执法等主管部门", "", .deadline, "改正"⟩
theorem rule_d40a66d9fc36_35 (e : Evidence) :
    review check_d40a66d9fc36_35 e = .matched ↔ matched check_d40a66d9fc36_35 e :=
  matched_iff check_d40a66d9fc36_35 e
example : tests check_d40a66d9fc36_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第三十七条（节选）　违反本条例规定，矿山、填埋场和消纳场堆放易产生扬尘物料，未实施分区作业并采取有效防尘措施的，由生态环境等主管部门责令限期改正，
限期指令核对
-/
def check_d40a66d9fc36_37 : Rule := ⟨"违反本条例规定，矿山、填埋场和消纳场堆放易产生扬尘物料，未实施分区作业并采取有效防尘措施的", "生态环境等主管部门", "", .deadline, "改正"⟩
theorem rule_d40a66d9fc36_37 (e : Evidence) :
    review check_d40a66d9fc36_37 e = .matched ↔ matched check_d40a66d9fc36_37 e :=
  matched_iff check_d40a66d9fc36_37 e
example : tests check_d40a66d9fc36_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第四十九条（节选）　违反本条例的规定，物业服务企业将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人的，由县级以上住房和城乡建设行政主管部门责令限期改正，
限期指令核对
-/
def check_88c5a80c8c16_49 : Rule := ⟨"违反本条例的规定，物业服务企业将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人的", "县级以上住房和城乡建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_88c5a80c8c16_49 (e : Evidence) :
    review check_88c5a80c8c16_49 e = .matched ↔ matched check_88c5a80c8c16_49 e :=
  matched_iff check_88c5a80c8c16_49 e
example : tests check_88c5a80c8c16_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第三十条（节选）　违反本条例规定，采矿权人未按照规定对可能被损毁的耕地、林地、草地进行表土剥离的，由自然资源主管部门责令限期改正；
限期指令核对
-/
def check_cab53316512f_30 : Rule := ⟨"违反本条例规定，采矿权人未按照规定对可能被损毁的耕地、林地、草地进行表土剥离的", "自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_cab53316512f_30 (e : Evidence) :
    review check_cab53316512f_30 e = .matched ↔ matched check_cab53316512f_30 e :=
  matched_iff check_cab53316512f_30 e
example : tests check_cab53316512f_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第二十二条（节选）　违反本条例第九条规定，能源管理人员和用能设备操作人员未经培训合格上岗的，由节能管理机构责令改正。
责令事项核对
-/
def check_8849bf7d82dd_22 : Rule := ⟨"违反本条例第九条规定，能源管理人员和用能设备操作人员未经培训合格上岗的", "节能管理机构", "", .unmarked, "改正"⟩
theorem rule_8849bf7d82dd_22 (e : Evidence) :
    review check_8849bf7d82dd_22 e = .matched ↔ matched check_8849bf7d82dd_22 e :=
  matched_iff check_8849bf7d82dd_22 e
example : tests check_8849bf7d82dd_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第二十四条（节选）　违反本条例第十二条第二款规定，使用伪造的节能产品认证标志或者冒用节能产品认证标志的，由县级以上人民政府市场监督管理部门责令改正，
责令事项核对
-/
def check_8849bf7d82dd_24 : Rule := ⟨"违反本条例第十二条第二款规定，使用伪造的节能产品认证标志或者冒用节能产品认证标志的", "县级以上人民政府市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_8849bf7d82dd_24 (e : Evidence) :
    review check_8849bf7d82dd_24 e = .matched ↔ matched check_8849bf7d82dd_24 e :=
  matched_iff check_8849bf7d82dd_24 e
example : tests check_8849bf7d82dd_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
