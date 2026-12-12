import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第十二条（节选）　任何单位和个人不得涂污、损毁或者擅自移动、拆除名人文化资源保护标识。
普遍禁止
-/
def check_2a953d9968cd_12 : Rule := ⟨.publicActors, "任何单位和个人", "涂污、损毁或者擅自移动、拆除名人文化资源保护标识", true⟩
theorem rule_2a953d9968cd_12 (xs : List Entry) :
    review check_2a953d9968cd_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a953d9968cd_12 x :=
  witness _ _
example : tests check_2a953d9968cd_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当加强本辖区内大气污染防治工作，配合有关部门做好大气污染防治相关监督管理工作。
乡镇和街道职责
-/
def check_94a8a79196ed_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强本辖区内大气污染防治工作，配合有关部门做好大气污染防治相关监督管理工作", false⟩
theorem rule_94a8a79196ed_3 (xs : List Entry) :
    review check_94a8a79196ed_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94a8a79196ed_3 x :=
  witness _ _
example : tests check_94a8a79196ed_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当按照养老服务设施专项规划要求，合理设置乡镇（街道）级居家养老服务中心与村（居）级居家养老服务中心。
乡镇和街道职责
-/
def check_289913d1a614_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照养老服务设施专项规划要求，合理设置乡镇（街道）级居家养老服务中心与村（居）级居家养老服务中心", false⟩
theorem rule_289913d1a614_11 (xs : List Entry) :
    review check_289913d1a614_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_289913d1a614_11 x :=
  witness _ _
example : tests check_289913d1a614_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第十四条（节选）　任何单位和个人不得违反村庄规划实施规划许可和建设活动。
普遍禁止
-/
def check_bdb1d17e94fa_14 : Rule := ⟨.publicActors, "任何单位和个人", "违反村庄规划实施规划许可和建设活动", true⟩
theorem rule_bdb1d17e94fa_14 (xs : List Entry) :
    review check_bdb1d17e94fa_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb1d17e94fa_14 x :=
  witness _ _
example : tests check_bdb1d17e94fa_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当定期巡查村庄规划实施和建设情况，及时发现和制止违法建设行为，并依法查处或者协助查处。
乡镇和街道职责
-/
def check_bdb1d17e94fa_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "定期巡查村庄规划实施和建设情况，及时发现和制止违法建设行为，并依法查处或者协助查处", false⟩
theorem rule_bdb1d17e94fa_19 (xs : List Entry) :
    review check_bdb1d17e94fa_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb1d17e94fa_19 x :=
  witness _ _
example : tests check_bdb1d17e94fa_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当根据村庄规划、基本公共服务标准以及村庄实际编制年度建设计划，组织推进基础设施和公共服务设施建设。
乡镇和街道职责
-/
def check_bdb1d17e94fa_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据村庄规划、基本公共服务标准以及村庄实际编制年度建设计划，组织推进基础设施和公共服务设施建设", false⟩
theorem rule_bdb1d17e94fa_20 (xs : List Entry) :
    review check_bdb1d17e94fa_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb1d17e94fa_20 x :=
  witness _ _
example : tests check_bdb1d17e94fa_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处应当根据村庄规划和实际需要建设、改造农村公共卫生厕所。
乡镇和街道职责
-/
def check_bdb1d17e94fa_23 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据村庄规划和实际需要建设、改造农村公共卫生厕所", false⟩
theorem rule_bdb1d17e94fa_23 (xs : List Entry) :
    review check_bdb1d17e94fa_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb1d17e94fa_23 x :=
  witness _ _
example : tests check_bdb1d17e94fa_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当组织建设村庄垃圾分类收集和再生资源回收设施，推进农村生活垃圾减量化、无害化、资源化。
乡镇和街道职责
-/
def check_bdb1d17e94fa_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织建设村庄垃圾分类收集和再生资源回收设施，推进农村生活垃圾减量化、无害化、资源化", false⟩
theorem rule_bdb1d17e94fa_24 (xs : List Entry) :
    review check_bdb1d17e94fa_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb1d17e94fa_24 x :=
  witness _ _
example : tests check_bdb1d17e94fa_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处应当加强对基础设施和公共服务设施运营维护的监督检查。
乡镇和街道职责
-/
def check_bdb1d17e94fa_28 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对基础设施和公共服务设施运营维护的监督检查", false⟩
theorem rule_bdb1d17e94fa_28 (xs : List Entry) :
    review check_bdb1d17e94fa_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb1d17e94fa_28 x :=
  witness _ _
example : tests check_bdb1d17e94fa_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第三十条（节选）　乡镇人民政府、街道办事处应当于相关规划管理事项办结后三个月内将办理结果和相关资料报送委托机关。
乡镇和街道职责
-/
def check_bdb1d17e94fa_30 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "于相关规划管理事项办结后三个月内将办理结果和相关资料报送委托机关", false⟩
theorem rule_bdb1d17e94fa_30 (xs : List Entry) :
    review check_bdb1d17e94fa_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb1d17e94fa_30 x :=
  witness _ _
example : tests check_bdb1d17e94fa_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府及其相关行政主管部门的要求，做好水资源保护的相关管理工作。
乡镇和街道职责
-/
def check_28af1bb4ab61_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照上级人民政府及其相关行政主管部门的要求，做好水资源保护的相关管理工作", false⟩
theorem rule_28af1bb4ab61_4 (xs : List Entry) :
    review check_28af1bb4ab61_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28af1bb4ab61_4 x :=
  witness _ _
example : tests check_28af1bb4ab61_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
