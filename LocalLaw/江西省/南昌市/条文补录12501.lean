import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第三十三条（节选）　能确定单位时间用水量的，所盗水量按其最大单位用水量和最小单位用水量的平均值乘以实际盗水时间计算；不能确定单位时间内用水量的，所盗水量按照其擅自安装的盗水表径或者管道口径最大流量乘以盗水时间计算。
两处明示条件及对应事项核对
-/
def check_76fc65901529_33 : Rule :=
  ⟨"能确定单位时间用水量的", "所盗水量按其最大单位用水量和最小单位用水量的平均值乘以实际盗水时间计算", "不能确定单位时间内用水量的", "所盗水量按照其擅自安装的盗水表径或者管道口径最大流量乘以盗水时间计算", .independent⟩
theorem rule_76fc65901529_33 (e : Evidence) :
    ((review check_76fc65901529_33 e).1 = .refer check_76fc65901529_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_76fc65901529_33.first = .yes) ∧
    ((review check_76fc65901529_33 e).2 = .refer check_76fc65901529_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_76fc65901529_33.second = .yes ∧ additional check_76fc65901529_33 e = .yes) :=
  review_iff check_76fc65901529_33 e
set_option maxRecDepth 4096 in
example : tests check_76fc65901529_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第二十一条（节选）　本市城市规划区内的城市管理活动，相关法律、法规已作规定的，依照其规定进行管理；法律、法规未作规定的，依照本条例进行管理。
两处明示条件及对应事项核对
-/
def check_9618c25b6bd6_21 : Rule :=
  ⟨"本市城市规划区内的城市管理活动，相关法律、法规已作规定的", "依照其规定进行管理", "法律、法规未作规定的", "依照本条例进行管理", .independent⟩
theorem rule_9618c25b6bd6_21 (e : Evidence) :
    ((review check_9618c25b6bd6_21 e).1 = .refer check_9618c25b6bd6_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9618c25b6bd6_21.first = .yes) ∧
    ((review check_9618c25b6bd6_21 e).2 = .refer check_9618c25b6bd6_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9618c25b6bd6_21.second = .yes ∧ additional check_9618c25b6bd6_21 e = .yes) :=
  review_iff check_9618c25b6bd6_21 e
set_option maxRecDepth 4096 in
example : tests check_9618c25b6bd6_21 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第二十六条（节选）　固定资产投资项目投入运行后能源消耗指标未达到节能评估审查要求的，由工业节能主管部门责令停止生产、使用，限期改造；不能改造、逾期未改造或者改造后仍未达到节能评估审查要求的，由工业节能主管部门报请本级人民政府按照国务院规定的权限责令关闭。
两处明示条件及对应事项核对
-/
def check_91690f3dd64b_26 : Rule :=
  ⟨"固定资产投资项目投入运行后能源消耗指标未达到节能评估审查要求的", "由工业节能主管部门责令停止生产、使用，限期改造", "不能改造、逾期未改造或者改造后仍未达到节能评估审查要求的", "由工业节能主管部门报请本级人民政府按照国务院规定的权限责令关闭", .independent⟩
theorem rule_91690f3dd64b_26 (e : Evidence) :
    ((review check_91690f3dd64b_26 e).1 = .refer check_91690f3dd64b_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_91690f3dd64b_26.first = .yes) ∧
    ((review check_91690f3dd64b_26 e).2 = .refer check_91690f3dd64b_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_91690f3dd64b_26.second = .yes ∧ additional check_91690f3dd64b_26 e = .yes) :=
  review_iff check_91690f3dd64b_26 e
set_option maxRecDepth 4096 in
example : tests check_91690f3dd64b_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第九条（节选）　房屋所有权人下落不明、产权归属不清的，代管人为房屋使用安全责任人；无代管人的，实际使用人为房屋使用安全责任人。
两处明示条件及对应事项核对
-/
def check_b95c3b1f5bf4_9 : Rule :=
  ⟨"房屋所有权人下落不明、产权归属不清的", "代管人为房屋使用安全责任人", "无代管人的", "实际使用人为房屋使用安全责任人", .independent⟩
theorem rule_b95c3b1f5bf4_9 (e : Evidence) :
    ((review check_b95c3b1f5bf4_9 e).1 = .refer check_b95c3b1f5bf4_9.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b95c3b1f5bf4_9.first = .yes) ∧
    ((review check_b95c3b1f5bf4_9 e).2 = .refer check_b95c3b1f5bf4_9.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b95c3b1f5bf4_9.second = .yes ∧ additional check_b95c3b1f5bf4_9 e = .yes) :=
  review_iff check_b95c3b1f5bf4_9 e
set_option maxRecDepth 4096 in
example : tests check_b95c3b1f5bf4_9 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第三十条（节选）　管道燃气用户不通过管道燃气计量表用气的，其用气量按照所接管道直径的计算流量乘以用气时间确定；采取其他方式使燃气计量表不计量或者少计量的，其用气量按照燃气计量表的最大额定流量乘以用气时间确定。
两处明示条件及对应事项核对
-/
def check_dfc427545f59_30 : Rule :=
  ⟨"管道燃气用户不通过管道燃气计量表用气的", "其用气量按照所接管道直径的计算流量乘以用气时间确定", "采取其他方式使燃气计量表不计量或者少计量的", "其用气量按照燃气计量表的最大额定流量乘以用气时间确定", .independent⟩
theorem rule_dfc427545f59_30 (e : Evidence) :
    ((review check_dfc427545f59_30 e).1 = .refer check_dfc427545f59_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dfc427545f59_30.first = .yes) ∧
    ((review check_dfc427545f59_30 e).2 = .refer check_dfc427545f59_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dfc427545f59_30.second = .yes ∧ additional check_dfc427545f59_30 e = .yes) :=
  review_iff check_dfc427545f59_30 e
set_option maxRecDepth 4096 in
example : tests check_dfc427545f59_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第三十六条（节选）　市爱卫会成员单位不依法履行爱国卫生工作职责的，由市爱卫会责令改正；拒不改正的，予以通报批评，并建议市人民政府或者有关部门对直接负责的主管人员和其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_467c592e8ec3_36 : Rule :=
  ⟨"市爱卫会成员单位不依法履行爱国卫生工作职责的", "由市爱卫会责令改正", "拒不改正的", "予以通报批评，并建议市人民政府或者有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", .later⟩
theorem rule_467c592e8ec3_36 (e : Evidence) :
    ((review check_467c592e8ec3_36 e).1 = .refer check_467c592e8ec3_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_467c592e8ec3_36.first = .yes) ∧
    ((review check_467c592e8ec3_36 e).2 = .refer check_467c592e8ec3_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_467c592e8ec3_36.second = .yes ∧ additional check_467c592e8ec3_36 e = .yes) :=
  review_iff check_467c592e8ec3_36 e
set_option maxRecDepth 4096 in
example : tests check_467c592e8ec3_36 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第二十二条（节选）　轨道交通建设涉及管线迁移的，管线产权单位应当按照经市规划部门批准的管线迁移方案及时迁移，轨道交通经营单位应当依法承担迁移费用；迁移中，管线产权单位要求提高标准或者增加管线容量、数量的，提高或者增加部分费用由管线产权单位承担。
两处明示条件及对应事项核对
-/
def check_28c96519ed73_22 : Rule :=
  ⟨"轨道交通建设涉及管线迁移的", "管线产权单位应当按照经市规划部门批准的管线迁移方案及时迁移，轨道交通经营单位应当依法承担迁移费用", "迁移中，管线产权单位要求提高标准或者增加管线容量、数量的", "提高或者增加部分费用由管线产权单位承担", .independent⟩
theorem rule_28c96519ed73_22 (e : Evidence) :
    ((review check_28c96519ed73_22 e).1 = .refer check_28c96519ed73_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_28c96519ed73_22.first = .yes) ∧
    ((review check_28c96519ed73_22 e).2 = .refer check_28c96519ed73_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_28c96519ed73_22.second = .yes ∧ additional check_28c96519ed73_22 e = .yes) :=
  review_iff check_28c96519ed73_22 e
set_option maxRecDepth 4096 in
example : tests check_28c96519ed73_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
