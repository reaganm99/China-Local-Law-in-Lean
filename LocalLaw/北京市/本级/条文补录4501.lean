import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第十二条（节选）　本市新增产业的禁止和限制目录，由市发展改革部门会同有关政府部门拟订，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_00d0640f5c72_12 : Rule := ⟨"本市新增产业的禁止和限制目录，由市发展改革部门会同有关政府部门拟订，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_00d0640f5c72_12 (e : Evidence) : review check_00d0640f5c72_12 e = .met ↔ inOrder check_00d0640f5c72_12 e :=
  ordered_iff check_00d0640f5c72_12 e
example : tests check_00d0640f5c72_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第四十条（节选）　企业固定资产投资项目审批实行告知承诺制，其范围由市发展改革部门拟订，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_00d0640f5c72_40 : Rule := ⟨"企业固定资产投资项目审批实行告知承诺制，其范围由市发展改革部门拟订，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_00d0640f5c72_40 (e : Evidence) : review check_00d0640f5c72_40 e = .met ↔ inOrder check_00d0640f5c72_40 e :=
  ordered_iff check_00d0640f5c72_40 e
example : tests check_00d0640f5c72_40 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第七条（节选）　市道、县道、乡道、村道规划由市交通行政管理部门会同市规划、发展改革等行政管理部门商相关区、县人民政府，按照城乡统一规划的原则组织编制，依法报市人民政府批准后实施。
报批后单项程序核对
-/
def check_45c91a7b44e6_7 : Rule := ⟨"市道、县道、乡道、村道规划由市交通行政管理部门会同市规划、发展改革等行政管理部门商相关区、县人民政府，按照城乡统一规划的原则组织编制，依法", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_45c91a7b44e6_7 (e : Evidence) : review check_45c91a7b44e6_7 e = .met ↔ inOrder check_45c91a7b44e6_7 e :=
  ordered_iff check_45c91a7b44e6_7 e
example : tests check_45c91a7b44e6_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第十五条（节选）　公路养护计划由市公路管理机构按照公路等级、里程、路况、养护定额及养护规范评定标准组织编制，报市交通行政管理部门批准后实施。
报批后单项程序核对
-/
def check_45c91a7b44e6_15 : Rule := ⟨"公路养护计划由市公路管理机构按照公路等级、里程、路况、养护定额及养护规范评定标准组织编制，", "报", "市交通行政管理部门", .approval, .implement, none⟩
theorem rule_45c91a7b44e6_15 (e : Evidence) : review check_45c91a7b44e6_15 e = .met ↔ inOrder check_45c91a7b44e6_15 e :=
  ordered_iff check_45c91a7b44e6_15 e
example : tests check_45c91a7b44e6_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第十一条（节选）　具体许可办法由市地方金融监督管理部门制定，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_29dd9e4fd8af_11 : Rule := ⟨"具体许可办法由市地方金融监督管理部门制定，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_29dd9e4fd8af_11 (e : Evidence) : review check_29dd9e4fd8af_11 e = .met ↔ inOrder check_29dd9e4fd8af_11 e :=
  ordered_iff check_29dd9e4fd8af_11 e
example : tests check_29dd9e4fd8af_11 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第三十七条（节选）　水务部门制订本行政区域的年度水量分配方案、调度计划以及水资源紧缺情况下的水量调度预案，报同级人民政府批准后执行。
报批后单项程序核对
-/
def check_2799126a165f_37 : Rule := ⟨"水务部门制订本行政区域的年度水量分配方案、调度计划以及水资源紧缺情况下的水量调度预案，", "报", "同级人民政府", .approval, .execute, none⟩
theorem rule_2799126a165f_37 (e : Evidence) : review check_2799126a165f_37 e = .met ↔ inOrder check_2799126a165f_37 e :=
  ordered_iff check_2799126a165f_37 e
example : tests check_2799126a165f_37 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三十三条（节选）　住房和城乡建设部门制定既有居住建筑节能改造计划，明确节能改造的范围、要求和项目实施单位，报同级人民政府批准后执行。
报批后单项程序核对
-/
def check_5f0023bddd78_33 : Rule := ⟨"住房和城乡建设部门制定既有居住建筑节能改造计划，明确节能改造的范围、要求和项目实施单位，", "报", "同级人民政府", .approval, .execute, none⟩
theorem rule_5f0023bddd78_33 (e : Evidence) : review check_5f0023bddd78_33 e = .met ↔ inOrder check_5f0023bddd78_33 e :=
  ordered_iff check_5f0023bddd78_33 e
example : tests check_5f0023bddd78_33 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第二十条（节选）　有偿出让的具体范围和办法由市城市管理部门会同市财政、规划和自然资源、发展和改革等部门拟订，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_a7be32fafc73_20 : Rule := ⟨"有偿出让的具体范围和办法由市城市管理部门会同市财政、规划和自然资源、发展和改革等部门拟订，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_a7be32fafc73_20 (e : Evidence) : review check_a7be32fafc73_20 e = .met ↔ inOrder check_a7be32fafc73_20 e :=
  ordered_iff check_a7be32fafc73_20 e
example : tests check_a7be32fafc73_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第二十一条（节选）　具体办法由市水行政部门会同有关部门制定，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_59c897e1fced_21 : Rule := ⟨"具体办法由市水行政部门会同有关部门制定，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_59c897e1fced_21 (e : Evidence) : review check_59c897e1fced_21 e = .met ↔ inOrder check_59c897e1fced_21 e :=
  ordered_iff check_59c897e1fced_21 e
example : tests check_59c897e1fced_21 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第十九条（节选）　保护范围由市或者区园林绿化部门会同同级水务、农业农村部门，按照维护湿地生态系统的整体性、联通性、稳定性及保护相关权利人利益的原则提出建议，经征求规划自然资源部门意见后，报市或者区人民政府批准后公布。
报批后单项程序核对
-/
def check_89753a224609_19 : Rule := ⟨"保护范围由市或者区园林绿化部门会同同级水务、农业农村部门，按照维护湿地生态系统的整体性、联通性、稳定性及保护相关权利人利益的原则提出建议，经征求规划自然资源部门意见后，", "报", "市或者区人民政府", .approval, .publish, none⟩
theorem rule_89753a224609_19 (e : Evidence) : review check_89753a224609_19 e = .met ↔ inOrder check_89753a224609_19 e :=
  ordered_iff check_89753a224609_19 e
example : tests check_89753a224609_19 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第七条（节选）　市、区城市管理部门应当会同同级发展改革、规划和自然资源等有关部门，根据国民经济和社会发展规划、国土空间规划、能源规划等，组织编制燃气发展规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_5f15951357a5_7 : Rule := ⟨"市、区城市管理部门应当会同同级发展改革、规划和自然资源等有关部门，根据国民经济和社会发展规划、国土空间规划、能源规划等，组织编制燃气发展规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_5f15951357a5_7 (e : Evidence) : review check_5f15951357a5_7 e = .met ↔ inOrder check_5f15951357a5_7 e :=
  ordered_iff check_5f15951357a5_7 e
example : tests check_5f15951357a5_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二十五条（节选）　具体办法由市人民政府统计机构制定，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_a87a2afb3323_25 : Rule := ⟨"具体办法由市人民政府统计机构制定，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_a87a2afb3323_25 (e : Evidence) : review check_a87a2afb3323_25 e = .met ↔ inOrder check_a87a2afb3323_25 e :=
  ordered_iff check_a87a2afb3323_25 e
example : tests check_a87a2afb3323_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
